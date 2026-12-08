.class public Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;
.implements Lcom/bytedance/adsdk/ahm/kgy/kgy/rz;


# instance fields
.field private final ahm:Z

.field private final ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final kgy:Ljava/lang/String;

.field private final noq:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

.field private final yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->rz:Ljava/util/List;

    .line 21
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->kgy()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->kgy:Ljava/lang/String;

    .line 22
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->noq()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->ahm:Z

    .line 23
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->uq:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    .line 24
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->uq()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 25
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->rz()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->noq:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 26
    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fpp;->ct()Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ahm/rz/kgy/ahm;->kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    .line 28
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    .line 29
    invoke-virtual {p1, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    .line 30
    invoke-virtual {p1, p2}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;)V

    .line 32
    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 33
    invoke-virtual {v1, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    .line 34
    invoke-virtual {p2, p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V

    return-void
.end method


# virtual methods
.method ahm()Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->uq:Lcom/bytedance/adsdk/ahm/rz/ahm/fpp$kgy;

    return-object v0
.end method

.method public ct()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->yo:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    return-object v0
.end method

.method public kgy()V
    .locals 2

    const/4 v0, 0x0

    .line 38
    :goto_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->rz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 39
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->rz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;

    invoke-interface {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;->kgy()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method kgy(Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->rz:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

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

.method public noq()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->ahm:Z

    return v0
.end method

.method public rz()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->ct:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
            "*",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/kgy/gm;->noq:Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;

    return-object v0
.end method
