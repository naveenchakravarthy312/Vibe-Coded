.class public final Lcom/inmobi/media/gu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/xu;

.field public final b:Lcom/inmobi/media/s8;

.field public final c:Lcom/inmobi/media/yb;

.field public final d:Lcom/inmobi/media/bu;

.field public final e:Lcom/inmobi/media/fu;

.field public final f:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/xu;Lcom/inmobi/media/s8;Lcom/inmobi/media/yb;Lcom/inmobi/media/bu;Lcom/inmobi/media/fu;Lcom/inmobi/media/bm;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/gu;->a:Lcom/inmobi/media/xu;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/gu;->b:Lcom/inmobi/media/s8;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/gu;->c:Lcom/inmobi/media/yb;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/gu;->d:Lcom/inmobi/media/bu;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 7
    iput-object p6, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 51
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 52
    iget-object v0, v0, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 53
    iget-object v0, v0, Lcom/inmobi/media/w70;->a:Ljava/util/LinkedHashMap;

    const/4 v1, 0x7

    .line 54
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/yt;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, v0, Lcom/inmobi/media/yt;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 56
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v3, "NativeClickProcessor"

    if-eqz v2, :cond_2

    if-eqz v0, :cond_1

    invoke-static {v0}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object v4, v1

    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "processAdChoiceAssetClick: url="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isNetworkUrl="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz v0, :cond_4

    .line 57
    invoke-static {v0}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_2

    .line 61
    :cond_3
    iget-object v2, p0, Lcom/inmobi/media/gu;->a:Lcom/inmobi/media/xu;

    invoke-virtual {v2, v0, v1}, Lcom/inmobi/media/xu;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 62
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "AdChoice URL is null or not a network URL, skipping"

    invoke-virtual {v0, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public final a(Lcom/inmobi/media/ma;)V
    .locals 6

    .line 77
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 78
    iget-object v0, v0, Lcom/inmobi/media/fu;->a:Lcom/inmobi/media/vg0;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, v0, Lcom/inmobi/media/vg0;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 80
    :goto_0
    iget-object v1, p1, Lcom/inmobi/media/ma;->a:Ljava/util/ArrayList;

    .line 81
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    invoke-static {v1}, Lcom/inmobi/media/eu;->a(Lcom/inmobi/media/fu;)Ljava/util/List;

    move-result-object v1

    .line 82
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_2

    .line 83
    iget-object v3, p1, Lcom/inmobi/media/ma;->a:Ljava/util/ArrayList;

    .line 84
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 85
    iget-object p1, p1, Lcom/inmobi/media/ma;->a:Ljava/util/ArrayList;

    .line 86
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processCompanionClick: VAST clickThroughUrl="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", companion trackers count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", using VAST trackers="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v3, "NativeClickProcessor"

    invoke-virtual {v2, v3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x1

    .line 87
    invoke-virtual {p0, p1, v0, v1}, Lcom/inmobi/media/gu;->a(SLjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/ns;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v1, "NativeClickProcessor"

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 15
    instance-of v3, p1, Lcom/inmobi/media/u90;

    if-nez v3, :cond_1

    instance-of v3, p1, Lcom/inmobi/media/yh0;

    if-nez v3, :cond_1

    instance-of v3, p1, Lcom/inmobi/media/ma;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v3, 0x1

    .line 16
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processIfMediaClickEvent: mediaEvent type="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isClickEvent="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_2
    instance-of v0, p1, Lcom/inmobi/media/u90;

    if-nez v0, :cond_3

    instance-of v2, p1, Lcom/inmobi/media/yh0;

    if-nez v2, :cond_3

    instance-of v2, p1, Lcom/inmobi/media/ma;

    if-eqz v2, :cond_b

    .line 18
    :cond_3
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_4

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v3, "Media click event detected, tracking user interaction"

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_4
    iget-object v2, p0, Lcom/inmobi/media/gu;->c:Lcom/inmobi/media/yb;

    invoke-virtual {v2}, Lcom/inmobi/media/yb;->f()V

    .line 20
    iget-object v2, p0, Lcom/inmobi/media/gu;->b:Lcom/inmobi/media/s8;

    sget-object v3, Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;->CLICK:Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;

    check-cast v2, Lcom/inmobi/media/k3;

    invoke-virtual {v2, v3}, Lcom/inmobi/media/k3;->a(Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;)V

    if-eqz v0, :cond_6

    .line 24
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Processing StaticClick event"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_5
    check-cast p1, Lcom/inmobi/media/u90;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/gu;->a(Lcom/inmobi/media/u90;)V

    return-void

    .line 28
    :cond_6
    instance-of v0, p1, Lcom/inmobi/media/yh0;

    .line 39
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_8

    if-eqz v2, :cond_7

    .line 40
    check-cast v2, Lcom/inmobi/media/bm;

    const-string p1, "Processing VideoClick event"

    invoke-virtual {v2, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_7
    invoke-virtual {p0}, Lcom/inmobi/media/gu;->b()V

    return-void

    .line 44
    :cond_8
    instance-of v0, p1, Lcom/inmobi/media/ma;

    if-eqz v0, :cond_a

    if-eqz v2, :cond_9

    .line 45
    check-cast v2, Lcom/inmobi/media/bm;

    const-string v0, "Processing CompanionClick event"

    invoke-virtual {v2, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_9
    check-cast p1, Lcom/inmobi/media/ma;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/gu;->a(Lcom/inmobi/media/ma;)V

    return-void

    :cond_a
    if-eqz v2, :cond_b

    .line 50
    check-cast v2, Lcom/inmobi/media/bm;

    const-string p1, "Unknown media event type, ignoring"

    invoke-virtual {v2, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public final a(Lcom/inmobi/media/u90;)V
    .locals 6

    .line 63
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 64
    iget-object v1, v0, Lcom/inmobi/media/fu;->a:Lcom/inmobi/media/vg0;

    if-eqz v1, :cond_0

    .line 65
    iget-object v1, v1, Lcom/inmobi/media/vg0;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 66
    :goto_0
    invoke-static {v0}, Lcom/inmobi/media/eu;->a(Lcom/inmobi/media/fu;)Ljava/util/List;

    move-result-object v0

    .line 67
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v3, "NativeClickProcessor"

    if-eqz v2, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processStaticClickEvent: VAST clickThroughUrl="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :cond_1
    invoke-static {v1}, Lcom/inmobi/media/ca;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 70
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "VAST URL is not a network URL, using static click URL"

    invoke-virtual {v0, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_2
    iget-object v1, p1, Lcom/inmobi/media/u90;->a:Ljava/lang/String;

    .line 72
    iget-object v0, p1, Lcom/inmobi/media/u90;->b:Ljava/util/ArrayList;

    .line 73
    iget-object p1, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Static click URL="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", trackers count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v3, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    .line 76
    invoke-virtual {p0, p1, v1, v0}, Lcom/inmobi/media/gu;->a(SLjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final a(S)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v1, "NativeClickProcessor"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAssetClickEvent: assetType="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const/4 v2, 0x7

    if-ne p1, v2, :cond_2

    if-eqz v0, :cond_1

    .line 7
    check-cast v0, Lcom/inmobi/media/bm;

    const-string p1, "Processing AD_CHOICE asset click"

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/gu;->a()V

    return-void

    :cond_2
    if-eqz v0, :cond_3

    .line 10
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Processing native asset click, tracking user interaction"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/gu;->c:Lcom/inmobi/media/yb;

    invoke-virtual {v0}, Lcom/inmobi/media/yb;->f()V

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/gu;->b:Lcom/inmobi/media/s8;

    sget-object v1, Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;->CLICK:Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;

    check-cast v0, Lcom/inmobi/media/k3;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/k3;->a(Lcom/iab/omid/library/inmobi/adsession/media/InteractionType;)V

    .line 13
    invoke-virtual {p0, p1}, Lcom/inmobi/media/gu;->b(S)V

    return-void
.end method

.method public final a(SLjava/lang/String;Ljava/util/List;)V
    .locals 7

    .line 88
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v1, "NativeClickProcessor"

    if-eqz v0, :cond_0

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "processAssetData: assetType="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", url="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", assetTrackers count="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 90
    iget-object v0, v0, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 91
    iget-object v0, v0, Lcom/inmobi/media/w70;->c:Ljava/util/List;

    .line 92
    const-string v2, "click"

    invoke-static {v2, v0}, Lcom/inmobi/media/ub;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    .line 93
    invoke-static {p3, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p3

    .line 94
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Response click trackers count="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", combined trackers count="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    :cond_1
    invoke-static {p2}, Lcom/inmobi/media/ca;->a(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ", fallbackUrl="

    const/4 v4, 0x0

    if-nez v2, :cond_5

    .line 97
    iget-object p2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz p2, :cond_2

    check-cast p2, Lcom/inmobi/media/bm;

    const-string p3, "URL is not a network URL, using main link from response"

    invoke-virtual {p2, v1, p3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_2
    iget-object p2, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 99
    iget-object p2, p2, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 100
    iget-object p2, p2, Lcom/inmobi/media/w70;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/MainLink;

    if-eqz p2, :cond_3

    .line 101
    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/Link;->getUrl()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_3
    move-object p2, v4

    .line 102
    :goto_0
    iget-object p3, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 103
    iget-object p3, p3, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 104
    iget-object p3, p3, Lcom/inmobi/media/w70;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/MainLink;

    if-eqz p3, :cond_4

    .line 105
    invoke-virtual {p3}, Lcom/inmobi/media/ads/network/inmobiJson/model/MainLink;->getFallbackUrl()Ljava/lang/String;

    move-result-object p3

    move-object v4, p3

    .line 107
    :cond_4
    iget-object p3, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz p3, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Main link URL="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p3, Lcom/inmobi/media/bm;

    invoke-virtual {p3, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    move-object v0, p3

    .line 115
    :cond_6
    :goto_1
    iget-object p3, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-nez p2, :cond_8

    if-eqz p3, :cond_7

    .line 116
    check-cast p3, Lcom/inmobi/media/bm;

    const-string p1, "Final URL is null, skipping click processing"

    invoke-virtual {p3, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void

    :cond_8
    if-eqz p3, :cond_9

    .line 120
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Handling click: finalUrl="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", firing "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " beacons"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p3, Lcom/inmobi/media/bm;

    invoke-virtual {p3, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_9
    iget-object p3, p0, Lcom/inmobi/media/gu;->a:Lcom/inmobi/media/xu;

    invoke-virtual {p3, p2, v4}, Lcom/inmobi/media/xu;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    iget-object p2, p0, Lcom/inmobi/media/gu;->d:Lcom/inmobi/media/bu;

    invoke-virtual {p2, p1, v0}, Lcom/inmobi/media/bu;->a(SLjava/util/List;)V

    return-void
.end method

.method public final b()V
    .locals 6

    .line 25
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 26
    iget-object v1, v0, Lcom/inmobi/media/fu;->a:Lcom/inmobi/media/vg0;

    if-eqz v1, :cond_0

    .line 27
    iget-object v1, v1, Lcom/inmobi/media/vg0;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 28
    :goto_0
    invoke-static {v0}, Lcom/inmobi/media/eu;->a(Lcom/inmobi/media/fu;)Ljava/util/List;

    move-result-object v0

    .line 29
    iget-object v2, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "processVideoClickEvent: VAST clickThroughUrl="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", trackers count="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v4, "NativeClickProcessor"

    invoke-virtual {v2, v4, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v2, 0x0

    .line 30
    invoke-virtual {p0, v2, v1, v0}, Lcom/inmobi/media/gu;->a(SLjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final b(S)V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/fu;->a:Lcom/inmobi/media/vg0;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/vg0;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 4
    :goto_0
    invoke-static {v0}, Lcom/inmobi/media/eu;->a(Lcom/inmobi/media/fu;)Ljava/util/List;

    move-result-object v0

    .line 5
    iget-object v3, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    const-string v4, "NativeClickProcessor"

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "processNativeAssetClick: assetId="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", VAST clickThroughUrl="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", VAST trackers count="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    invoke-static {v1}, Lcom/inmobi/media/ca;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "VAST URL is not a network URL, using response asset click URL"

    invoke-virtual {v0, v4, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/w70;->a:Ljava/util/LinkedHashMap;

    .line 12
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/yt;

    if-eqz v0, :cond_3

    .line 13
    iget-object v0, v0, Lcom/inmobi/media/yt;->a:Ljava/lang/String;

    move-object v1, v0

    goto :goto_1

    :cond_3
    move-object v1, v2

    .line 14
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/gu;->e:Lcom/inmobi/media/fu;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/fu;->b:Lcom/inmobi/media/w70;

    .line 16
    iget-object v0, v0, Lcom/inmobi/media/w70;->a:Ljava/util/LinkedHashMap;

    .line 17
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/yt;

    if-eqz p1, :cond_4

    .line 18
    iget-object p1, p1, Lcom/inmobi/media/yt;->b:Ljava/util/List;

    if-eqz p1, :cond_4

    .line 19
    const-string v0, "click"

    invoke-static {v0, p1}, Lcom/inmobi/media/ub;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    :cond_4
    if-nez v2, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    move-object v0, p1

    goto :goto_2

    :cond_5
    move-object v0, v2

    .line 20
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/gu;->f:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Response asset URL="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", trackers count="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v4, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const/4 p1, 0x0

    .line 24
    invoke-virtual {p0, p1, v1, v0}, Lcom/inmobi/media/gu;->a(SLjava/lang/String;Ljava/util/List;)V

    return-void
.end method
