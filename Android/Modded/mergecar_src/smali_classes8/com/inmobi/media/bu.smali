.class public final Lcom/inmobi/media/bu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/au;

.field public final b:Lcom/inmobi/media/zt;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ug0;Lcom/inmobi/media/i1;Lcom/inmobi/media/v70;)V
    .locals 5

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Lcom/inmobi/media/au;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 8
    iget-object v2, p1, Lcom/inmobi/media/ug0;->a:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz p1, :cond_1

    .line 9
    iget-object v3, p1, Lcom/inmobi/media/ug0;->b:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    const/16 v4, 0x18

    .line 10
    invoke-direct {v0, p2, v2, v3, v4}, Lcom/inmobi/media/au;-><init>(Lcom/inmobi/media/i1;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/inmobi/media/bu;->a:Lcom/inmobi/media/au;

    if-eqz p1, :cond_3

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/ug0;->d:Ljava/util/ArrayList;

    .line 12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    :cond_2
    :goto_2
    if-ge v0, p2, :cond_3

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    move-object v3, v2

    check-cast v3, Lcom/inmobi/media/kx;

    .line 14
    iget-object v3, v3, Lcom/inmobi/media/kx;->b:Ljava/lang/String;

    .line 15
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    const-string v4, "Impression"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 44
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 45
    :cond_3
    new-instance p1, Lcom/inmobi/media/du;

    invoke-direct {p1, p3, v1}, Lcom/inmobi/media/du;-><init>(Lcom/inmobi/media/v70;Ljava/util/ArrayList;)V

    .line 51
    new-instance p2, Lcom/inmobi/media/zt;

    iget-object p3, p0, Lcom/inmobi/media/bu;->a:Lcom/inmobi/media/au;

    invoke-direct {p2, p3, p1}, Lcom/inmobi/media/zt;-><init>(Lcom/inmobi/media/au;Lcom/inmobi/media/du;)V

    iput-object p2, p0, Lcom/inmobi/media/bu;->b:Lcom/inmobi/media/zt;

    return-void
.end method


# virtual methods
.method public final a(SLjava/util/List;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[AdFlow] Firing Click Event Beacons for asset type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[EVENTTYPE]"

    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/bu;->b:Lcom/inmobi/media/zt;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/zt;->c:Lcom/inmobi/media/y6;

    .line 5
    new-instance v1, Lcom/inmobi/media/qn0;

    invoke-direct {v1, p1, p2}, Lcom/inmobi/media/qn0;-><init>(Ljava/util/Map;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    return-void
.end method
