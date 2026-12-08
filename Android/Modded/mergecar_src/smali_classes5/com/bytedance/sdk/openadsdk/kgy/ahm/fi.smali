.class public Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;
.super Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;
.source "SourceFile"


# instance fields
.field protected final ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field protected ct:I

.field private fi:Z

.field private gf:Z

.field protected kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

.field protected noq:I

.field protected final rz:Landroid/content/Context;

.field protected uq:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

.field protected yo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IZ)V
    .locals 7

    .line 55
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;-><init>()V

    .line 59
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 60
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->rz:Landroid/content/Context;

    .line 61
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ct:I

    .line 62
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->noq:I

    .line 63
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->yo:Ljava/lang/String;

    if-eqz p4, :cond_0

    .line 65
    new-instance p4, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->yo:Ljava/lang/String;

    invoke-direct {p4, p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->uq:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    .line 66
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/dg;

    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->uq:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-object v3, p0

    move-object v2, p1

    move-object v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/dg;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;)V

    iput-object v1, v3, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    return-void

    :cond_0
    move-object v3, p0

    return-void
.end method

.method private kgy(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 126
    const-string p1, "embeded_ad"

    return-object p1

    .line 120
    :cond_0
    const-string p1, "interaction"

    return-object p1

    .line 117
    :cond_1
    const-string p1, "banner_ad"

    return-object p1
.end method

.method private kgy(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 75
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 76
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_0

    .line 78
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 82
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 83
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    :goto_1
    if-ge v1, p1, :cond_1

    .line 85
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method


# virtual methods
.method public fi()Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->uq:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    return-object v0
.end method

.method public getExtraInfo(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nmy()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nmy()Ljava/util/Map;

    move-result-object v0

    .line 104
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 105
    const-string v0, "XOs5sBuoe8apRNFS"

    const/16 v1, 0x69

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40BqQFW/iHbBblsww=="

    const-string v3, "b9oDlBe1f8KhTv5QnB0="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 106
    const-string v0, "TTNativeAdImpl"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMediaExtraInfo()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nmy()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNativeAdData()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdData;
    .locals 2

    .line 269
    new-instance v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/uq;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->fi()Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/uq;-><init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;)V

    return-object v0
.end method

.method public kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            "Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p3, :cond_1

    goto :goto_0

    .line 224
    :cond_1
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_2

    :goto_0
    return-void

    .line 230
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->yo()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 231
    invoke-direct {p0, p3, p4}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p4

    :cond_3
    move-object v4, p4

    if-eqz p5, :cond_4

    if-eqz p6, :cond_4

    .line 235
    invoke-interface {p6}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->ahm()Z

    move-result p4

    if-eqz p4, :cond_4

    .line 237
    new-instance p4, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;

    invoke-direct {p4, p0, p6}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi$1;-><init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V

    invoke-virtual {p5, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy:Lcom/bytedance/sdk/openadsdk/core/dg;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p6

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V

    .line 261
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_5

    .line 262
    new-instance p1, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;-><init>(I)V

    goto :goto_1

    :cond_5
    const/4 p1, 0x0

    .line 264
    :goto_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1, p2, p1}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;)V

    return-void
.end method

.method protected kgy(Ljava/lang/String;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->yo:Ljava/lang/String;

    return-void
.end method

.method public loss(Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 167
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->gf:Z

    if-nez v0, :cond_0

    .line 168
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/utils/ikw;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 169
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->gf:Z

    :cond_0
    return-void
.end method

.method public registerViewForInteraction(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            "Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionCallback;",
            ")V"
        }
    .end annotation

    .line 210
    invoke-virtual/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->registerViewForInteraction(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;)V

    return-void
.end method

.method public registerViewForInteraction(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Landroid/view/View;",
            "Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    goto :goto_0

    .line 192
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_2

    :goto_0
    return-void

    .line 204
    :cond_2
    new-instance v7, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;

    invoke-direct {v7, p5}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;)V

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V

    return-void
.end method

.method public showPrivacyActivity()V
    .locals 0

    return-void
.end method

.method public win(Ljava/lang/Double;)V
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->fi:Z

    if-nez v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/ikw;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/Double;)V

    const/4 p1, 0x1

    .line 156
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->fi:Z

    :cond_0
    return-void
.end method

.method protected yo()Z
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 137
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1

    return v1

    .line 141
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/fi;->noq:I

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz(I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    return v2

    :cond_2
    return v1
.end method
