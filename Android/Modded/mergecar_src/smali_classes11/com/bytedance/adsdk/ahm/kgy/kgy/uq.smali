.class public Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;
.implements Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;
.implements Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;


# instance fields
.field private final ahm:Landroid/graphics/RectF;

.field private final ct:Landroid/graphics/RectF;

.field private final fi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;",
            ">;"
        }
    .end annotation
.end field

.field private final gf:Lcom/bytedance/adsdk/ahm/gf;

.field private final kgy:Landroid/graphics/Paint;

.field private final noq:Ljava/lang/String;

.field private nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

.field private ra:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;",
            ">;"
        }
    .end annotation
.end field

.field private final rz:Landroid/graphics/Matrix;

.field private final uq:Landroid/graphics/Path;

.field private final yo:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/dg;Lcom/bytedance/adsdk/ahm/yo;)V
    .locals 7

    .line 70
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/dg;->kgy()Ljava/lang/String;

    move-result-object v3

    .line 71
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/dg;->rz()Z

    move-result v4

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/dg;->ahm()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, p4, p2, v0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    .line 72
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/dg;->ahm()Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy(Ljava/util/List;)Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    move-result-object v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 70
    invoke-direct/range {v0 .. v6}, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Ljava/lang/String;ZLjava/util/List;Lcom/bytedance/adsdk/ahm/rz/kgy/at;)V

    return-void
.end method

.method constructor <init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Ljava/lang/String;ZLjava/util/List;Lcom/bytedance/adsdk/ahm/rz/kgy/at;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/gf;",
            "Lcom/bytedance/adsdk/ahm/rz/rz/kgy;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;",
            ">;",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/at;",
            ")V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/kgy/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ahm:Landroid/graphics/RectF;

    .line 56
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    .line 57
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->uq:Landroid/graphics/Path;

    .line 58
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ct:Landroid/graphics/RectF;

    .line 77
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->noq:Ljava/lang/String;

    .line 78
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->gf:Lcom/bytedance/adsdk/ahm/gf;

    .line 79
    iput-boolean p4, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->yo:Z

    .line 80
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    if-eqz p6, :cond_0

    .line 83
    invoke-virtual {p6}, Lcom/bytedance/adsdk/ahm/rz/kgy/at;->ra()Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    .line 84
    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)V

    .line 85
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p1, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 88
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 89
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_2

    .line 90
    invoke-interface {p5, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 91
    instance-of p4, p3, Lcom/bytedance/adsdk/ahm/kgy/kgy/ra;

    if-eqz p4, :cond_1

    .line 92
    check-cast p3, Lcom/bytedance/adsdk/ahm/kgy/kgy/ra;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 96
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_1
    if-ltz p2, :cond_3

    .line 97
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/bytedance/adsdk/ahm/kgy/kgy/ra;

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p4

    invoke-interface {p5, p4}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ra;->kgy(Ljava/util/ListIterator;)V

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private ct()Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 208
    :goto_0
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 209
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method static kgy(Ljava/util/List;)Lcom/bytedance/adsdk/ahm/rz/kgy/at;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/rz;",
            ">;)",
            "Lcom/bytedance/adsdk/ahm/rz/kgy/at;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 47
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 48
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/rz/ahm/rz;

    .line 49
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    if-eqz v2, :cond_0

    .line 50
    check-cast v1, Lcom/bytedance/adsdk/ahm/rz/kgy/at;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/gf;",
            "Lcom/bytedance/adsdk/ahm/yo;",
            "Lcom/bytedance/adsdk/ahm/rz/rz/kgy;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/rz;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    .line 36
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 37
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/adsdk/ahm/rz/ahm/rz;

    invoke-interface {v2, p0, p1, p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/rz;->kgy(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/yo;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 39
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method ahm()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;",
            ">;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ra:Ljava/util/List;

    if-nez v0, :cond_1

    .line 130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ra:Ljava/util/List;

    const/4 v0, 0x0

    .line 131
    :goto_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 132
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 133
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;

    if-eqz v2, :cond_0

    .line 134
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ra:Ljava/util/List;

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 138
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ra:Ljava/util/List;

    return-object v0
.end method

.method public kgy()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->gf:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method

.method public kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 4

    .line 171
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->yo:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 176
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    if-eqz p2, :cond_2

    .line 177
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 178
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object p2

    if-nez p2, :cond_1

    const/16 p2, 0x64

    goto :goto_0

    :cond_1
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_0
    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    int-to-float p3, p3

    mul-float/2addr p2, p3

    const/high16 p3, 0x437f0000    # 255.0f

    div-float/2addr p2, p3

    mul-float/2addr p2, p3

    float-to-int p3, p2

    .line 185
    :cond_2
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->gf:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/gf;->gf()Z

    move-result p2

    const/16 v0, 0xff

    const/4 v1, 0x1

    if-eqz p2, :cond_3

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ct()Z

    move-result p2

    if-eqz p2, :cond_3

    if-eq p3, v0, :cond_3

    move p2, v1

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    if-eqz p2, :cond_4

    .line 187
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ahm:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 188
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ahm:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {p0, v2, v3, v1}, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 189
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy:Landroid/graphics/Paint;

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 190
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ahm:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->kgy:Landroid/graphics/Paint;

    invoke-static {p1, v2, v3}, Lcom/bytedance/adsdk/ahm/noq/noq;->kgy(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_4
    if-eqz p2, :cond_5

    move p3, v0

    .line 194
    :cond_5
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_2
    if-ltz v0, :cond_7

    .line 195
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 196
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;

    if-eqz v2, :cond_6

    .line 197
    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-interface {v1, p1, v2, p3}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    :cond_6
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_8

    .line 202
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_8
    :goto_3
    return-void
.end method

.method public kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 3

    .line 221
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 222
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    if-eqz p2, :cond_0

    .line 223
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    .line 225
    :cond_0
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ct:Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 226
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ltz p2, :cond_2

    .line 227
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 228
    instance-of v1, v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;

    if-eqz v1, :cond_1

    .line 229
    check-cast v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ct:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-interface {v0, v1, v2, p3}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ct;->kgy(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    .line 230
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->ct:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    :cond_1
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public kgy(Ljava/util/List;Ljava/util/List;)V
    .locals 3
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

    .line 114
    new-instance p2, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 115
    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 117
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_0

    .line 118
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 119
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;->kgy(Ljava/util/List;Ljava/util/List;)V

    .line 120
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method rz()Landroid/graphics/Matrix;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object v0

    return-object v0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 146
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public uq()Landroid/graphics/Path;
    .locals 4

    .line 152
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 153
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->nu:Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;

    if-eqz v0, :cond_0

    .line 154
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/dg;->uq()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->uq:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 157
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->yo:Z

    if-eqz v0, :cond_1

    .line 158
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->uq:Landroid/graphics/Path;

    return-object v0

    .line 160
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_3

    .line 161
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->fi:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 162
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;

    if-eqz v2, :cond_2

    .line 163
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->uq:Landroid/graphics/Path;

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;

    invoke-interface {v1}, Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;->uq()Landroid/graphics/Path;

    move-result-object v1

    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->rz:Landroid/graphics/Matrix;

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 166
    :cond_3
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/uq;->uq:Landroid/graphics/Path;

    return-object v0
.end method
