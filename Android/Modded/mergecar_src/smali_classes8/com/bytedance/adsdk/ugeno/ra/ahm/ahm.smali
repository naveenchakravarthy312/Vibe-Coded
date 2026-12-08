.class public Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;
.super Lcom/bytedance/adsdk/ugeno/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm$kgy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/adsdk/ugeno/ahm/kgy<",
        "Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;",
        ">;"
    }
.end annotation


# instance fields
.field private ax:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->ax:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->wbb:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;->setEventMap(Ljava/util/Map;)V

    .line 31
    invoke-super {p0}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;->ahm()V

    return-void
.end method

.method public synthetic kgy()Landroid/view/View;
    .locals 1

    .line 10
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->rz()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    return-object v0
.end method

.method public ra()Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;
    .locals 1

    .line 36
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm$kgy;

    invoke-direct {v0, p0}, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm$kgy;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/kgy;)V

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;
    .locals 2

    .line 23
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->ahm:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->ax:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    .line 24
    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/ct;)V

    .line 25
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;->ax:Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    return-object v0
.end method
