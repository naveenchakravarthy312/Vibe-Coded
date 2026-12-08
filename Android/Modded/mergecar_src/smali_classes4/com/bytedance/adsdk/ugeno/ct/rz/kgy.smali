.class public Lcom/bytedance/adsdk/ugeno/ct/rz/kgy;
.super Lcom/bytedance/adsdk/ugeno/ct/ahm/kgy;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/adsdk/ugeno/ct/ahm/kgy;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 17
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/kgy;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_0

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/kgy;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/kgy;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ahm(Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 24
    :cond_1
    const-string v1, "SwiperView"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->noq(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    .line 25
    instance-of v1, v0, Lcom/bytedance/adsdk/ugeno/rz;

    if-eqz v1, :cond_2

    .line 26
    check-cast v0, Lcom/bytedance/adsdk/ugeno/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/rz;->rz()V

    :cond_2
    :goto_0
    return-void
.end method
