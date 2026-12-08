.class public Lcom/bytedance/adsdk/ahm/kgy/kgy/um;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;
.implements Lcom/bytedance/adsdk/ahm/kgy/kgy/twf;


# instance fields
.field private final ahm:Ljava/lang/String;

.field private final ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

.field private final kgy:Landroid/graphics/Path;

.field private noq:Z

.field private final rz:Z

.field private final uq:Lcom/bytedance/adsdk/ahm/gf;

.field private final yo:Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/xh;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    .line 27
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->yo:Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;

    .line 30
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/xh;->kgy()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->ahm:Ljava/lang/String;

    .line 31
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/xh;->rz()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->rz:Z

    .line 32
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->uq:Lcom/bytedance/adsdk/ahm/gf;

    .line 33
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/xh;->ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/fi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/kgy/fi;->uq()Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    .line 34
    invoke-virtual {p2, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    .line 35
    invoke-virtual {p1, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    return-void
.end method

.method private ahm()V
    .locals 1

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->noq:Z

    .line 44
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->uq:Lcom/bytedance/adsdk/ahm/gf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/gf;->invalidateSelf()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->ahm()V

    return-void
.end method

.method public kgy(Ljava/util/List;Ljava/util/List;)V
    .locals 5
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

    const/4 p2, 0x0

    const/4 v0, 0x0

    .line 49
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 50
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;

    .line 51
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;

    .line 52
    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    move-result-object v3

    sget-object v4, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    if-ne v3, v4, :cond_0

    .line 55
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->yo:Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;

    invoke-virtual {v1, v2}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;->kgy(Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;)V

    .line 56
    invoke-virtual {v2, p0}, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    goto :goto_1

    .line 57
    :cond_0
    instance-of v2, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/fpp;

    if-eqz v2, :cond_2

    if-nez p2, :cond_1

    .line 59
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 61
    :cond_1
    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/fpp;

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 64
    :cond_3
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;->kgy(Ljava/util/List;)V

    return-void
.end method

.method public uq()Landroid/graphics/Path;
    .locals 3

    .line 68
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->noq:Z

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    return-object v0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 74
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->rz:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 75
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->noq:Z

    .line 76
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    return-object v0

    .line 79
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;->yo()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Path;

    if-nez v0, :cond_2

    .line 83
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    return-object v0

    .line 85
    :cond_2
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    invoke-virtual {v2, v0}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 86
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 88
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->yo:Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ahm/kgy/kgy/ahm;->kgy(Landroid/graphics/Path;)V

    .line 90
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->noq:Z

    .line 91
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/um;->kgy:Landroid/graphics/Path;

    return-object v0
.end method
