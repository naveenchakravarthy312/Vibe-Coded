.class public abstract Lcom/bytedance/adsdk/ahm/rz/rz/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;
.implements Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;


# instance fields
.field final ahm:Lcom/bytedance/adsdk/ahm/gf;

.field private final at:Landroid/graphics/Paint;

.field private ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

.field private bmz:F

.field ct:F

.field private final dg:Landroid/graphics/RectF;

.field private final fi:Landroid/graphics/Matrix;

.field private final fpp:Landroid/graphics/RectF;

.field private fpz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/rz/kgy;",
            ">;"
        }
    .end annotation
.end field

.field private ft:Z

.field private final gf:Landroid/graphics/Matrix;

.field private gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

.field private ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

.field private final jpc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "**>;>;"
        }
    .end annotation
.end field

.field final kgy:Landroid/graphics/Matrix;

.field private final kus:Landroid/graphics/Paint;

.field private lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

.field noq:Landroid/graphics/BlurMaskFilter;

.field private final nu:Landroid/graphics/Paint;

.field private final ra:Landroid/graphics/Paint;

.field final rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

.field private final sx:Ljava/lang/String;

.field private final twf:Landroid/graphics/Paint;

.field private uf:Landroid/graphics/Paint;

.field private final um:Landroid/graphics/RectF;

.field final uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

.field private final vg:Landroid/graphics/Matrix;

.field private final vs:Landroid/graphics/RectF;

.field private wy:Z

.field private final xh:Landroid/graphics/RectF;

.field private final yo:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;)V
    .locals 4

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    .line 100
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    .line 101
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf:Landroid/graphics/Matrix;

    .line 102
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    .line 103
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->nu:Landroid/graphics/Paint;

    .line 104
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    .line 105
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    invoke-direct {v0, v1}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->twf:Landroid/graphics/Paint;

    .line 106
    new-instance v2, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kus:Landroid/graphics/Paint;

    .line 107
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    .line 108
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->dg:Landroid/graphics/RectF;

    .line 109
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    .line 110
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->um:Landroid/graphics/RectF;

    .line 111
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    .line 113
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy:Landroid/graphics/Matrix;

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->jpc:Ljava/util/List;

    .line 132
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ft:Z

    const/4 v1, 0x0

    .line 138
    iput v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ct:F

    .line 142
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vg:Landroid/graphics/Matrix;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 144
    iput v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->bmz:F

    .line 147
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm:Lcom/bytedance/adsdk/ahm/gf;

    .line 148
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    .line 149
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->noq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "#draw"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->sx:Ljava/lang/String;

    .line 150
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->at()Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    move-result-object p1

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    if-ne p1, v1, :cond_0

    .line 151
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    goto :goto_0

    .line 153
    :cond_0
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 156
    :goto_0
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->vs()Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/kgy/at;->ra()Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    .line 157
    invoke-virtual {p1, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 159
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->ra()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->ra()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 160
    new-instance p1, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->ra()Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    .line 161
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 164
    invoke-virtual {p2, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    goto :goto_1

    .line 166
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->rz()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 167
    invoke-virtual {p0, p2}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    .line 168
    invoke-virtual {p2, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    goto :goto_2

    .line 171
    :cond_2
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at()V

    return-void
.end method

.method private ahm(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 568
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 569
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 570
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 571
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v0, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 572
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 573
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    int-to-float p3, p3

    const p4, 0x40233333    # 2.55f

    mul-float/2addr p3, p4

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 574
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 575
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private ahm(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 4

    .line 455
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 459
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->at()Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    move-result-object v0

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 464
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->um:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 465
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->um:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, p2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 466
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->um:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 468
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_2
    :goto_0
    return-void
.end method

.method private ahm(Z)V
    .locals 1

    .line 625
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ft:Z

    if-eq p1, v0, :cond_0

    .line 626
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ft:Z

    .line 627
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->twf()V

    :cond_0
    return-void
.end method

.method private at()V
    .locals 3

    .line 209
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->uq()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 210
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->uq()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    .line 211
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;->kgy()V

    .line 212
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    new-instance v2, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$1;

    invoke-direct {v2, p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$1;-><init>(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)V

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 218
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;->yo()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Z)V

    .line 219
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    invoke-virtual {p0, v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    return-void

    .line 221
    :cond_1
    invoke-direct {p0, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Z)V

    return-void
.end method

.method private ct(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 610
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->nu:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 611
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 612
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    int-to-float p4, p4

    const v1, 0x40233333    # 2.55f

    mul-float/2addr p4, v1

    float-to-int p4, p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 613
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 614
    iget-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p4, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 615
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 616
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 617
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method static kgy(Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Landroid/content/Context;)Lcom/bytedance/adsdk/ahm/rz/rz/kgy;
    .locals 6

    .line 60
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->nu()Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    move-object v2, p1

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown layer type "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->nu()Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 p0, 0x0

    return-object p0

    .line 79
    :pswitch_0
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf;

    invoke-direct {p0, p2, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/gf;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;)V

    return-object p0

    .line 77
    :pswitch_1
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/noq;

    invoke-direct {p0, p2, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/noq;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;)V

    return-object p0

    .line 69
    :pswitch_2
    const-string p0, "text:"

    invoke-static {p2, p1, p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 70
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/rz;

    invoke-direct {p0, p2, p1, p4}, Lcom/bytedance/adsdk/ahm/rz/rz/rz;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Landroid/content/Context;)V

    return-object p0

    .line 71
    :cond_0
    const-string p0, "videoview:"

    invoke-static {p2, p1, p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 72
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/ra;

    invoke-direct {p0, p2, p1, p4}, Lcom/bytedance/adsdk/ahm/rz/rz/ra;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Landroid/content/Context;)V

    return-object p0

    .line 74
    :cond_1
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/uq;

    invoke-direct {p0, p2, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/uq;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;)V

    return-object p0

    .line 67
    :pswitch_3
    new-instance p0, Lcom/bytedance/adsdk/ahm/rz/rz/fi;

    invoke-direct {p0, p2, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/fi;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;)V

    return-object p0

    .line 64
    :pswitch_4
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    .line 65
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->yo()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/bytedance/adsdk/ahm/yo;->ahm(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    move-object v2, p1

    move-object v1, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Ljava/util/List;Lcom/bytedance/adsdk/ahm/yo;Landroid/content/Context;)V

    return-object v0

    :pswitch_5
    move-object v2, p1

    move-object v1, p2

    move-object v4, p3

    .line 62
    new-instance p1, Lcom/bytedance/adsdk/ahm/rz/rz/yo;

    invoke-direct {p1, v1, v2, p0, v4}, Lcom/bytedance/adsdk/ahm/rz/rz/yo;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Lcom/bytedance/adsdk/ahm/rz/rz/ahm;Lcom/bytedance/adsdk/ahm/yo;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private kgy(Landroid/graphics/Canvas;)V
    .locals 9

    .line 391
    const-string v0, "Layer#clearLayer"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 393
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v4, v1, v2

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float v5, v1, v2

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    add-float v6, v1, v2

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float v7, v1, v2

    iget-object v8, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kus:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 394
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    return-void
.end method

.method private kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;)V
    .locals 7

    .line 489
    const-string v0, "Layer#saveLayer"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 490
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->nu:Landroid/graphics/Paint;

    const/16 v3, 0x13

    invoke-static {p1, v1, v2, v3}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;I)V

    .line 491
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_0

    .line 494
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;)V

    .line 496
    :cond_0
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    const/4 v0, 0x0

    .line 497
    :goto_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_a

    .line 498
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;

    .line 499
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 500
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->rz()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 501
    sget-object v4, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->kgy()Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/16 v5, 0xff

    const/4 v6, 0x1

    if-eq v4, v6, :cond_8

    const/4 v6, 0x2

    if-eq v4, v6, :cond_5

    const/4 v5, 0x3

    if-eq v4, v5, :cond_3

    const/4 v5, 0x4

    if-eq v4, v5, :cond_1

    goto :goto_1

    .line 513
    :cond_1
    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 514
    invoke-direct {p0, p1, p2, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    .line 516
    :cond_2
    invoke-direct {p0, p1, p2, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    .line 532
    :cond_3
    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 533
    invoke-direct {p0, p1, p2, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ct(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    .line 535
    :cond_4
    invoke-direct {p0, p1, p2, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    :cond_5
    if-nez v0, :cond_6

    .line 521
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 522
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 523
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 525
    :cond_6
    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 526
    invoke-direct {p0, p1, p2, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    .line 528
    :cond_7
    invoke-direct {p0, p1, p2, v2}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    goto :goto_1

    .line 507
    :cond_8
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kus()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 508
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 509
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_9
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 540
    :cond_a
    const-string p2, "Layer#restoreLayer"

    invoke-static {p2}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 541
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 542
    invoke-static {p2}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    return-void
.end method

.method private kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;)V"
        }
    .end annotation

    .line 579
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 580
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v0, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 581
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 582
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 559
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 560
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v0, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 561
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 562
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    int-to-float p3, p3

    const p4, 0x40233333    # 2.55f

    mul-float/2addr p3, p4

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 563
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 10

    .line 398
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 399
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 403
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_5

    .line 405
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;

    .line 406
    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v5}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 407
    invoke-virtual {v5}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Path;

    if-eqz v5, :cond_4

    .line 414
    iget-object v6, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v6, v5}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 415
    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v5, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 417
    sget-object v5, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->kgy()Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_6

    const/4 v6, 0x2

    if-eq v5, v6, :cond_6

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1

    const/4 v6, 0x4

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 427
    :cond_1
    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->uq()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_3

    .line 431
    :cond_2
    :goto_1
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    invoke-virtual {v4, v5, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    if-nez v3, :cond_3

    .line 436
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    invoke-virtual {v4, v5}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_2

    .line 438
    :cond_3
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget-object v6, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    .line 439
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iget-object v6, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    .line 440
    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget-object v7, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v8, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    .line 441
    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iget-object v8, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpp:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    .line 442
    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 438
    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 448
    :cond_5
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->xh:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 450
    invoke-virtual {p1, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_6
    :goto_3
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Z)V

    return-void
.end method

.method private static kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/ct;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->yo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/adsdk/ahm/gf;->noq(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/ra;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 94
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/ra;->ra()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private kus()Z
    .locals 4

    .line 546
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    .line 549
    :goto_0
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 550
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->kgy()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi;->kgy()Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    move-result-object v2

    sget-object v3, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->uq:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    if-eq v2, v3, :cond_1

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    return-object p0
.end method

.method private rz(F)V
    .locals 2

    .line 385
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->jpc()Lcom/bytedance/adsdk/ahm/yo;

    move-result-object v0

    .line 386
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/yo;->rz()Lcom/bytedance/adsdk/ahm/um;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->noq()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/adsdk/ahm/um;->kgy(Ljava/lang/String;F)V

    return-void
.end method

.method private rz(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 587
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 588
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 589
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    int-to-float p4, p4

    const v1, 0x40233333    # 2.55f

    mul-float/2addr p4, v1

    float-to-int p4, p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 590
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 591
    iget-object p4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p4, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 592
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 593
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 594
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private twf()V
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method

.method private uq(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Matrix;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            "Landroid/graphics/Path;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->nu:Landroid/graphics/Paint;

    invoke-static {p1, v0, v1}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 600
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Path;

    .line 601
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {v0, p3}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 602
    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    invoke-virtual {p3, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 603
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p4}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    int-to-float p3, p3

    const p4, 0x40233333    # 2.55f

    mul-float/2addr p3, p4

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 604
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 605
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private vs()V
    .locals 2

    .line 655
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 658
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    if-nez v0, :cond_1

    .line 659
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    return-void

    .line 663
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    .line 664
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    :goto_0
    if-eqz v0, :cond_2

    .line 666
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 667
    iget-object v0, v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public ahm(F)Landroid/graphics/BlurMaskFilter;
    .locals 3

    .line 682
    iget v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ct:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_0

    .line 683
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->noq:Landroid/graphics/BlurMaskFilter;

    return-object p1

    .line 685
    :cond_0
    new-instance v0, Landroid/graphics/BlurMaskFilter;

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p1, v1

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v0, v1, v2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->noq:Landroid/graphics/BlurMaskFilter;

    .line 686
    iput p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ct:F

    return-object v0
.end method

.method ahm()Lcom/bytedance/adsdk/ahm/rz/rz/ct;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    return-object v0
.end method

.method public ahm(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 0

    .line 485
    invoke-virtual {p0, p3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(I)V

    return-void
.end method

.method ahm(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    return-void
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    if-eqz v0, :cond_0

    .line 247
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->yo()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public fi()Z
    .locals 1

    .line 632
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ft:Z

    return v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 673
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->noq()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public kgy()V
    .locals 0

    .line 189
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->twf()V

    return-void
.end method

.method kgy(F)V
    .locals 3

    .line 637
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy(F)V

    .line 638
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    .line 639
    :goto_0
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 640
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    invoke-virtual {v2, p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 643
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ay:Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    if-eqz v0, :cond_1

    .line 644
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;->kgy(F)V

    .line 646
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    if-eqz v0, :cond_2

    .line 647
    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(F)V

    .line 649
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->jpc:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    .line 650
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->jpc:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method protected kgy(I)V
    .locals 2

    .line 478
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    :goto_0
    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    int-to-float p1, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p1, v1

    mul-float/2addr v0, p1

    .line 481
    iput v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->bmz:F

    return-void
.end method

.method public kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 6

    .line 274
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->sx:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 275
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ft:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->ay()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 279
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs()V

    .line 280
    const-string v0, "Layer#parentMatrix"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 281
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vg:Landroid/graphics/Matrix;

    invoke-virtual {v1, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 282
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 283
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-virtual {v1, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 284
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 285
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    iget-object v3, v3, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 287
    :cond_1
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 292
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 294
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    .line 296
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    const/16 v0, 0x64

    :goto_1
    int-to-float p3, p3

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p3, v1

    int-to-float v0, v0

    mul-float/2addr p3, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p3, v0

    mul-float/2addr p3, v1

    float-to-int p3, p3

    .line 300
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz()Z

    move-result v0

    const-string v1, "Layer#drawLayer"

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo()Z

    move-result v0

    if-nez v0, :cond_3

    .line 301
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 302
    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 303
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    .line 304
    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 305
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->sx:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz(F)V

    return-void

    .line 309
    :cond_3
    const-string v0, "Layer#computeBounds"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 310
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 312
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    invoke-direct {p0, v2, p2}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 314
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 315
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-direct {p0, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 320
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->dg:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 322
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf:Landroid/graphics/Matrix;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    .line 323
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf:Landroid/graphics/Matrix;

    invoke-virtual {v2}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v2

    if-nez v2, :cond_4

    .line 324
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf:Landroid/graphics/Matrix;

    invoke-virtual {v2, v2}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 325
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gf:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->dg:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 327
    :cond_4
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->dg:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 328
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 331
    :cond_5
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 336
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_8

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_8

    .line 337
    const-string v0, "Layer#saveLayer"

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 338
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 339
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ra:Landroid/graphics/Paint;

    invoke-static {p1, v2, v3}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 340
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 343
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;)V

    .line 344
    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 345
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1, v2, p3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ahm(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    .line 346
    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 348
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->yo()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 349
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fi:Landroid/graphics/Matrix;

    invoke-direct {p0, p1, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;)V

    .line 352
    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz()Z

    move-result v1

    const-string v2, "Layer#restoreLayer"

    if-eqz v1, :cond_7

    .line 353
    const-string v1, "Layer#drawMatte"

    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 354
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 355
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->twf:Landroid/graphics/Paint;

    const/16 v5, 0x13

    invoke-static {p1, v3, v4, v5}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;I)V

    .line 356
    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 357
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;)V

    .line 359
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    .line 360
    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 362
    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 363
    invoke-static {v1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 366
    :cond_7
    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/ct;->kgy(Ljava/lang/String;)V

    .line 367
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 368
    invoke-static {v2}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    .line 371
    :cond_8
    iget-boolean p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->wy:Z

    if-eqz p2, :cond_9

    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    if-eqz p2, :cond_9

    .line 372
    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 373
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    const p3, -0x3d7fd

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    const/high16 p3, 0x40800000    # 4.0f

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 375
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 376
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 377
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    const p3, 0x50ebebeb

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 381
    :cond_9
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->sx:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz(F)V

    return-void

    .line 276
    :cond_a
    :goto_2
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->sx:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/adsdk/ahm/ct;->ahm(Ljava/lang/String;)F

    return-void
.end method

.method public kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 1

    .line 255
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs:Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 256
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vs()V

    .line 257
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    if-eqz p3, :cond_1

    .line 260
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 261
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 262
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy:Landroid/graphics/Matrix;

    iget-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->fpz:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    iget-object p3, p3, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 264
    :cond_0
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->lqi:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    if-eqz p1, :cond_1

    .line 265
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy:Landroid/graphics/Matrix;

    iget-object p1, p1, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 269
    :cond_1
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy:Landroid/graphics/Matrix;

    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uq:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "**>;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->jpc:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method kgy(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    return-void
.end method

.method public kgy(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;",
            ">;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method kgy(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 181
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 182
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->uf:Landroid/graphics/Paint;

    .line 184
    :cond_0
    iput-boolean p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->wy:Z

    return-void
.end method

.method public noq()F
    .locals 1

    .line 473
    iget v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->bmz:F

    return v0
.end method

.method public nu()Lcom/bytedance/adsdk/ahm/ct/ra;
    .locals 1

    .line 692
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->lqi()Lcom/bytedance/adsdk/ahm/ct/ra;

    move-result-object v0

    return-object v0
.end method

.method public ra()Lcom/bytedance/adsdk/ahm/rz/ahm/kgy;
    .locals 1

    .line 678
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ct;->ioy()Lcom/bytedance/adsdk/ahm/rz/ahm/kgy;

    move-result-object v0

    return-object v0
.end method

.method rz()Z
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->ioy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public uq()Landroid/graphics/Matrix;
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->vg:Landroid/graphics/Matrix;

    return-object v0
.end method

.method yo()Z
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->gm:Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/fi;->ahm()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
