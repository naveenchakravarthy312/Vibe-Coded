.class public Lcom/bytedance/adsdk/ahm/rz/kgy/fi;
.super Lcom/bytedance/adsdk/ahm/rz/kgy/kus;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/adsdk/ahm/rz/kgy/kus<",
        "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
        "Landroid/graphics/Path;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/yo/kgy<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/kus;",
            ">;>;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/rz/kgy/kus;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic ahm()Z
    .locals 1

    .line 11
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/rz/kgy/kus;->ahm()Z

    move-result v0

    return v0
.end method

.method public synthetic kgy()Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
    .locals 1

    .line 11
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ahm/rz/kgy/fi;->uq()Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic rz()Ljava/util/List;
    .locals 1

    .line 11
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/rz/kgy/kus;->rz()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 11
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/rz/kgy/kus;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;
    .locals 2

    .line 18
    new-instance v0, Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/kgy/fi;->kgy:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/twf;-><init>(Ljava/util/List;)V

    return-object v0
.end method
