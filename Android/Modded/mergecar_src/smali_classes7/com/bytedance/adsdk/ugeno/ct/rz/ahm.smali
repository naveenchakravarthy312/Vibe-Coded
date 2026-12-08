.class public Lcom/bytedance/adsdk/ugeno/ct/rz/ahm;
.super Lcom/bytedance/adsdk/ugeno/ct/ahm/kgy;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/adsdk/ugeno/ct/ahm/kgy;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 3

    .line 20
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/ahm;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_0

    .line 24
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/ahm;->noq:Ljava/util/Map;

    const-string v1, "position"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 26
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result v1

    .line 28
    :cond_1
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/ahm;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/ct/rz/ahm;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ahm(Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 32
    :cond_2
    const-string v2, "SwiperView"

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->noq(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    .line 33
    instance-of v2, v0, Lcom/bytedance/adsdk/ugeno/rz;

    if-eqz v2, :cond_3

    .line 34
    check-cast v0, Lcom/bytedance/adsdk/ugeno/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/rz;->kgy(I)V

    :cond_3
    :goto_0
    return-void
.end method
