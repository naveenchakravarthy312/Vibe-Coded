.class public final Lcom/inmobi/media/xb0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/sb0;

.field public final b:Lcom/inmobi/media/fb0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/sb0;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/xb0;->a:Lcom/inmobi/media/sb0;

    .line 3
    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getMaxRetries()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x1

    .line 4
    :goto_1
    new-instance v0, Lcom/inmobi/media/fb0;

    .line 6
    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->getDisableOnMaxRetries()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 7
    sget-object p2, Lcom/inmobi/media/eb0;->b:Lcom/inmobi/media/eb0;

    goto :goto_2

    .line 9
    :cond_2
    sget-object p2, Lcom/inmobi/media/eb0;->a:Lcom/inmobi/media/eb0;

    .line 10
    :goto_2
    invoke-direct {v0, p1, p2}, Lcom/inmobi/media/fb0;-><init>(ILcom/inmobi/media/eb0;)V

    .line 11
    iput-object v0, p0, Lcom/inmobi/media/xb0;->b:Lcom/inmobi/media/fb0;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/mb0;)Ljava/util/ArrayList;
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p1, Lcom/inmobi/media/mb0;->b:Ljava/util/LinkedHashMap;

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 11
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 12
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/pc0;

    .line 13
    iget-object v3, p0, Lcom/inmobi/media/xb0;->a:Lcom/inmobi/media/sb0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    iget-object v3, v3, Lcom/inmobi/media/sb0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Manifest signal \'"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\' has no registered collector \u2014 reporting telemetry"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    const-string v1, "trigger"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9da

    .line 43
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    const-string v3, "errorCode"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Lkotlin/Pair;

    const/4 v5, 0x0

    aput-object v1, v3, v5

    const/4 v1, 0x1

    aput-object v2, v3, v1

    .line 44
    invoke-static {v3}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    .line 45
    const-string v2, "SynapseCollectorCompleted"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_4

    .line 46
    :cond_1
    iget-object v3, v1, Lcom/inmobi/media/pc0;->a:Lcom/inmobi/media/zc0;

    .line 47
    instance-of v5, v3, Lcom/inmobi/media/yc0;

    if-eqz v5, :cond_6

    .line 48
    check-cast v3, Lcom/inmobi/media/yc0;

    .line 49
    iget-object v5, v3, Lcom/inmobi/media/yc0;->a:Ljava/util/List;

    .line 50
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 59
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 60
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 61
    sget-object v8, Lcom/inmobi/media/oc0;->b:Lcom/inmobi/media/nc0;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    sget-object v8, Lcom/inmobi/media/oc0;->h:Lkotlin/enums/EnumEntries;

    .line 63
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/inmobi/media/oc0;

    .line 64
    iget v10, v10, Lcom/inmobi/media/oc0;->a:I

    if-ne v10, v7, :cond_3

    goto :goto_2

    :cond_4
    move-object v9, v4

    .line 65
    :goto_2
    check-cast v9, Lcom/inmobi/media/oc0;

    if-eqz v9, :cond_2

    .line 66
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 67
    :cond_5
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v4

    .line 68
    new-instance v5, Lcom/inmobi/media/ec0;

    .line 69
    iget-wide v6, v3, Lcom/inmobi/media/yc0;->b:J

    .line 70
    invoke-direct {v5, v4, v6, v7}, Lcom/inmobi/media/ec0;-><init>(Ljava/util/Set;J)V

    goto :goto_3

    .line 75
    :cond_6
    instance-of v4, v3, Lcom/inmobi/media/xc0;

    if-eqz v4, :cond_7

    .line 76
    new-instance v5, Lcom/inmobi/media/dc0;

    .line 77
    check-cast v3, Lcom/inmobi/media/xc0;

    .line 78
    iget v4, v3, Lcom/inmobi/media/xc0;->a:I

    .line 79
    iget-object v3, v3, Lcom/inmobi/media/xc0;->b:Ljava/lang/Long;

    .line 80
    invoke-direct {v5, v4, v3}, Lcom/inmobi/media/dc0;-><init>(ILjava/lang/Long;)V

    .line 87
    :goto_3
    new-instance v4, Lcom/inmobi/media/gc0;

    .line 88
    iget-object v1, v1, Lcom/inmobi/media/pc0;->b:Lcom/inmobi/media/lc0;

    .line 89
    iget-object v3, p0, Lcom/inmobi/media/xb0;->b:Lcom/inmobi/media/fb0;

    .line 90
    invoke-direct {v4, v2, v5, v1, v3}, Lcom/inmobi/media/gc0;-><init>(Ljava/lang/String;Lcom/inmobi/media/fc0;Lcom/inmobi/media/lc0;Lcom/inmobi/media/fb0;)V

    :goto_4
    if-eqz v4, :cond_0

    .line 91
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 92
    :cond_7
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    :cond_8
    return-object v0
.end method
