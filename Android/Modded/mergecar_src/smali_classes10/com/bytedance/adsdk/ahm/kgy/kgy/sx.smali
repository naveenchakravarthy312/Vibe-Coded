.class public Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;
.super Lcom/bytedance/adsdk/ahm/kgy/kgy/kgy;
.source "SourceFile"


# instance fields
.field private final ct:Ljava/lang/String;

.field private fi:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Landroid/graphics/ColorFilter;",
            "Landroid/graphics/ColorFilter;",
            ">;"
        }
    .end annotation
.end field

.field private final noq:Z

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

.field private final yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/um;)V
    .locals 11

    .line 29
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->yo()Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/ahm/um$kgy;->kgy()Landroid/graphics/Paint$Cap;

    move-result-object v4

    .line 30
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->fi()Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/ahm/um$ahm;->kgy()Landroid/graphics/Paint$Join;

    move-result-object v5

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->gf()F

    move-result v6

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->rz()Lcom/bytedance/adsdk/ahm/rz/kgy/uq;

    move-result-object v7

    .line 31
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->uq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    move-result-object v8

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ct()Ljava/util/List;

    move-result-object v9

    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->noq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    move-result-object v10

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 29
    invoke-direct/range {v1 .. v10}, Lcom/bytedance/adsdk/ahm/kgy/kgy/kgy;-><init>(Lcom/bytedance/adsdk/ahm/gf;Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Landroid/graphics/Paint$Cap;Landroid/graphics/Paint$Join;FLcom/bytedance/adsdk/ahm/rz/kgy/uq;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;Ljava/util/List;Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;)V

    .line 32
    iput-object v3, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->uq:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    .line 33
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->kgy()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->ct:Ljava/lang/String;

    .line 34
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ra()Z

    move-result p1

    iput-boolean p1, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->noq:Z

    .line 35
    invoke-virtual {p3}, Lcom/bytedance/adsdk/ahm/rz/ahm/um;->ahm()Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/kgy/kgy;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object p1

    iput-object p1, v1, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 36
    invoke-virtual {p1, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 37
    invoke-virtual {v3, p1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 2

    .line 41
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->noq:Z

    if-eqz v0, :cond_0

    return-void

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->ahm:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/ahm/ahm;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/ahm;->gf()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 45
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->fi:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    if-eqz v0, :cond_1

    .line 46
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->ahm:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/sx;->fi:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->yo()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 48
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/adsdk/ahm/kgy/kgy/kgy;->kgy(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    return-void
.end method
