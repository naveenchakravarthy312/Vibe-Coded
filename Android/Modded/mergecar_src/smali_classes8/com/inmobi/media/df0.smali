.class public final Lcom/inmobi/media/df0;
.super Lcom/inmobi/media/jm;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lcom/inmobi/media/kf0;

.field public final c:Lcom/inmobi/media/ff0;

.field public final d:Lcom/inmobi/media/core/config/models/SignalsConfig;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/kf0;Lcom/inmobi/media/ff0;)V
    .locals 1

    .line 1
    const-string v0, "https://www.123.com"

    invoke-direct {p0, v0}, Lcom/inmobi/media/jm;-><init>(Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/df0;->b:Lcom/inmobi/media/kf0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/df0;->c:Lcom/inmobi/media/ff0;

    .line 4
    sget-object p1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class p2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p1

    .line 5
    check-cast p1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/df0;->d:Lcom/inmobi/media/core/config/models/SignalsConfig;

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/g4;)Lcom/inmobi/media/ay;
    .locals 7

    .line 1
    new-instance v0, Lcom/inmobi/media/ay;

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/media/df0;->b(Lcom/inmobi/media/g4;)Lcom/inmobi/media/ah;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x36

    .line 4
    const-string v1, "https://www.123.com"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/inmobi/media/ay;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Lcom/inmobi/media/t70;Lcom/inmobi/media/z70;I)V

    return-object v0
.end method

.method public final b(Lcom/inmobi/media/g4;)Lcom/inmobi/media/ah;
    .locals 8

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2
    invoke-static {}, Lcom/inmobi/media/yf0;->a()Lcom/inmobi/media/zf0;

    move-result-object v1

    .line 3
    iget-boolean v1, v1, Lcom/inmobi/media/zf0;->b:Z

    .line 4
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    .line 5
    const-string v2, "is-unifid-service-used"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    invoke-static {v0}, Lcom/inmobi/media/jm;->e(Ljava/util/Map;)V

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/df0;->c:Lcom/inmobi/media/ff0;

    .line 9
    iget-object v1, v1, Lcom/inmobi/media/ff0;->a:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 10
    const-string v2, "p-keywords"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 11
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 12
    sget-object v2, Lcom/inmobi/media/ta;->a:Ljava/util/HashMap;

    .line 13
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 14
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 19
    iget-object v1, p0, Lcom/inmobi/media/df0;->c:Lcom/inmobi/media/ff0;

    .line 20
    iget-object v1, v1, Lcom/inmobi/media/ff0;->b:Ljava/util/Map;

    if-eqz v1, :cond_2

    .line 21
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 22
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 23
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 24
    :cond_2
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 25
    check-cast v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 26
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getExt()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 27
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 28
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "im-ext"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    :cond_3
    sget-object v2, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->s()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    .line 30
    sget-boolean v3, Lcom/inmobi/media/ie;->e:Z

    if-eqz v3, :cond_4

    move-object v3, v4

    goto :goto_2

    .line 33
    :cond_4
    sget-object v3, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    if-eqz v3, :cond_5

    goto :goto_2

    .line 34
    :cond_5
    sget-object v3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v3, :cond_6

    move-object v3, v4

    goto :goto_1

    .line 35
    :cond_6
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v5, "display_info_store"

    invoke-static {v3, v5}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v3

    .line 36
    iget-object v3, v3, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v5, "gesture_margin"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 37
    :goto_1
    sput-object v3, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    :goto_2
    if-eqz v3, :cond_7

    .line 38
    const-string v5, "d-device-gesture-margins"

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    :cond_7
    invoke-static {v0}, Lcom/inmobi/media/jm;->d(Ljava/util/Map;)V

    .line 41
    invoke-static {v0}, Lcom/inmobi/media/jm;->f(Ljava/util/Map;)V

    .line 43
    sget-object v3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 44
    invoke-static {v3}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_8

    .line 45
    const-class v3, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v1, v3}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 46
    check-cast v1, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 47
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig;->isCCTEnabled()Z

    move-result v1

    if-eqz v1, :cond_8

    move v1, v6

    goto :goto_3

    :cond_8
    move v1, v5

    .line 48
    :goto_3
    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    .line 49
    const-string v3, "cct-enabled"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    invoke-static {v0}, Lcom/inmobi/media/jm;->a(Ljava/util/Map;)V

    .line 51
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v1

    const-string v3, "h-user-agent"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v1, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    invoke-static {}, Lcom/inmobi/media/d40;->b()Ljava/util/LinkedHashMap;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 53
    :cond_9
    sget-object v1, Lcom/inmobi/media/h90;->a:Ljava/util/Set;

    iget-object v1, p0, Lcom/inmobi/media/df0;->b:Lcom/inmobi/media/kf0;

    .line 54
    invoke-static {}, Lcom/inmobi/media/j30;->d()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 55
    const-string v3, "1"

    goto :goto_4

    .line 57
    :cond_a
    const-string v3, "0"

    .line 58
    :goto_4
    const-string v7, "u-age-restricted"

    invoke-static {v7, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 59
    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v3

    .line 60
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 61
    invoke-static {p1, v1}, Lcom/inmobi/media/yf0;->a(Lcom/inmobi/media/g4;Lcom/inmobi/media/kf0;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 62
    invoke-static {p1}, Lcom/inmobi/media/ak;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 63
    invoke-static {p1}, Lcom/inmobi/media/ck;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 64
    invoke-static {}, Lcom/inmobi/media/j30;->b()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 65
    invoke-interface {v1, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    invoke-virtual {p1, v1}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 67
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 68
    sget-object v1, Lcom/inmobi/media/xq;->a:Lcom/inmobi/media/xq;

    invoke-static {p1}, Lcom/inmobi/media/xq;->a(Lcom/inmobi/media/g4;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 69
    invoke-static {p1}, Lcom/inmobi/media/h8;->a(Lcom/inmobi/media/g4;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 70
    sget-object v1, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    .line 71
    iget-object v1, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "d-app-set-id"

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 72
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_5

    .line 73
    :cond_b
    sget-object v1, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/google/android/gms/appset/AppSetIdInfo;->getId()Ljava/lang/String;

    move-result-object v4

    :cond_c
    if-nez v4, :cond_d

    .line 74
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_5

    .line 75
    :cond_d
    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    new-array v3, v6, [Lkotlin/Pair;

    aput-object v1, v3, v5

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 76
    invoke-virtual {p1, v1}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 77
    :goto_5
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 78
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    iget-object v1, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "d-t1"

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 80
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_6

    .line 82
    :cond_e
    invoke-static {}, Lcom/inmobi/media/ud;->p()Ljava/util/HashMap;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 83
    invoke-virtual {p1, v1}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 84
    :goto_6
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 85
    iget-object v1, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v3, "n-h-id"

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 86
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v1, :cond_f

    .line 87
    new-instance v3, Lcom/inmobi/media/wy;

    invoke-direct {v3, v1}, Lcom/inmobi/media/wy;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Lcom/inmobi/media/wy;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 90
    :cond_f
    sget-object v1, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    .line 91
    iget-boolean v1, p1, Lcom/inmobi/media/g4;->a:Z

    if-eqz v1, :cond_10

    .line 92
    const-string v1, "anonymisation"

    const-string v3, "true"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v1, Lorg/json/JSONArray;

    .line 94
    iget-object v3, p1, Lcom/inmobi/media/g4;->b:Ljava/util/List;

    .line 95
    invoke-direct {v1, v3}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "reason"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    :cond_10
    invoke-virtual {p1, v0}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 97
    invoke-static {}, Lcom/inmobi/media/r5;->a()Z

    move-result p1

    if-nez p1, :cond_11

    .line 98
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    goto :goto_7

    .line 100
    :cond_11
    sget-object p1, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    const-string v1, "d-app-set-scope"

    if-eqz p1, :cond_12

    .line 101
    invoke-virtual {p1}, Lcom/google/android/gms/appset/AppSetIdInfo;->getScope()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_14

    .line 102
    :cond_12
    sget-object p1, Lcom/inmobi/media/r5;->b:Ljava/lang/String;

    if-eqz p1, :cond_13

    .line 103
    invoke-static {v1, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    goto :goto_7

    .line 104
    :cond_13
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    .line 105
    :cond_14
    :goto_7
    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 108
    invoke-static {}, Lcom/inmobi/media/ie;->c()Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 109
    sget-object p1, Lcom/inmobi/media/k2;->c:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 110
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 111
    new-instance v1, Lorg/json/JSONArray;

    .line 112
    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 113
    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 114
    const-string v1, "u-r-crid"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    :cond_15
    sget-object p1, Lcom/inmobi/media/jl;->d:Lcom/inmobi/media/jl;

    invoke-virtual {p1}, Lcom/inmobi/media/jl;->a()Lorg/json/JSONObject;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_16

    .line 117
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "audioObject"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    :cond_16
    iget-object p1, p0, Lcom/inmobi/media/df0;->d:Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPublisherConfig()Lcom/inmobi/media/core/config/models/SignalsConfig$PublisherConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/SignalsConfig$PublisherConfig;->getEnableAB()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 119
    sget-object p1, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    .line 120
    invoke-virtual {p1, v6, v6, v6, v6}, Lcom/inmobi/media/d30;->a(ZZZZ)Lorg/json/JSONObject;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_17

    .line 122
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "extData"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_17
    sget-byte p1, Lcom/inmobi/media/l5;->g:B

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 124
    const-string v1, "u-appsecure"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    invoke-static {}, Lcom/inmobi/media/fc;->e()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 126
    invoke-static {}, Lcom/inmobi/media/fc;->d()Ljava/lang/String;

    move-result-object p1

    .line 127
    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 128
    sget-object p1, Lcom/inmobi/media/fc;->h:Ljava/lang/String;

    .line 129
    const-string v1, "ik"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    invoke-static {}, Lcom/inmobi/media/fc;->d()Ljava/lang/String;

    move-result-object p1

    const-string v1, "c_data"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget p1, Lcom/inmobi/media/fc;->e:I

    .line 132
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "aKV"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    :cond_18
    invoke-static {}, Lcom/inmobi/media/yg;->b()Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_19

    .line 135
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "consentObject"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    :cond_19
    sget-boolean p1, Lcom/inmobi/media/k80;->h:Z

    .line 137
    sget-object v1, Lcom/inmobi/media/l5;->f:Ljava/util/HashMap;

    .line 138
    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 139
    invoke-virtual {v2, p1}, Lcom/inmobi/media/ud;->a(Z)Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 140
    invoke-static {}, Lcom/inmobi/media/fk;->a()Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 141
    invoke-static {v0}, Lcom/inmobi/media/jm;->c(Ljava/util/Map;)V

    .line 142
    invoke-static {v0}, Lcom/inmobi/media/jm;->b(Ljava/util/Map;)V

    .line 143
    invoke-static {v0}, Lcom/inmobi/media/h50;->b(Ljava/util/Map;)V

    .line 144
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object p1

    const-string v1, "User-Agent"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    new-instance p1, Lcom/inmobi/media/ah;

    invoke-direct {p1, v0}, Lcom/inmobi/media/ah;-><init>(Ljava/util/HashMap;)V

    return-object p1
.end method
