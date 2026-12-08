.class public final Lcom/inmobi/media/v1;
.super Lcom/inmobi/media/jm;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lcom/inmobi/media/kf0;

.field public final c:Lcom/inmobi/media/t1;

.field public final d:Lcom/inmobi/media/ze0;

.field public final e:Lcom/inmobi/media/am;

.field public final f:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/inmobi/media/kf0;Lcom/inmobi/media/t1;Lcom/inmobi/media/ze0;Lcom/inmobi/media/bm;Z)V
    .locals 0

    .line 1
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez p1, :cond_0

    .line 46
    const-string p1, "https://ads.inmobi.com/sdk"

    :cond_0
    invoke-direct {p0, p1}, Lcom/inmobi/media/jm;-><init>(Ljava/lang/String;)V

    .line 47
    iput-object p2, p0, Lcom/inmobi/media/v1;->b:Lcom/inmobi/media/kf0;

    .line 48
    iput-object p3, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 49
    iput-object p4, p0, Lcom/inmobi/media/v1;->d:Lcom/inmobi/media/ze0;

    .line 51
    iput-object p5, p0, Lcom/inmobi/media/v1;->e:Lcom/inmobi/media/am;

    .line 52
    iput-boolean p6, p0, Lcom/inmobi/media/v1;->f:Z

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/g4;)Lcom/inmobi/media/ay;
    .locals 10

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2
    invoke-static {v0}, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 4
    sget-object v2, Lcom/inmobi/media/k80;->d:Ljava/lang/String;

    if-eqz v2, :cond_1f

    .line 5
    const-string v3, "account_id"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    invoke-static {}, Lcom/inmobi/media/ie;->c()Ljava/util/HashMap;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 11
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 12
    iget-object v2, v2, Lcom/inmobi/media/t1;->a:Ljava/lang/String;

    .line 13
    const-string v3, "client-request-id"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    const-string v2, "sdk-flavor"

    const-string v3, "row"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 16
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    const-string v2, "format"

    const-string v3, "unifiedSdkJson"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 19
    iget-object v2, v2, Lcom/inmobi/media/t1;->e:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 20
    const-string v3, "adtype"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    invoke-static {}, Lcom/inmobi/media/yf0;->a()Lcom/inmobi/media/zf0;

    move-result-object v2

    .line 23
    iget-boolean v2, v2, Lcom/inmobi/media/zf0;->b:Z

    .line 24
    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    .line 25
    const-string v3, "is-unifid-service-used"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 27
    iget-wide v2, v2, Lcom/inmobi/media/t1;->c:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    .line 28
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "im-plid"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    :cond_1
    invoke-static {v1}, Lcom/inmobi/media/jm;->e(Ljava/util/Map;)V

    .line 30
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 31
    sget-object v3, Lcom/inmobi/media/ta;->a:Ljava/util/HashMap;

    .line 32
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 33
    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 34
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 35
    iget-object v2, v2, Lcom/inmobi/media/t1;->g:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 36
    const-string v3, "p-keywords"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    :cond_2
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 38
    iget-object v2, v2, Lcom/inmobi/media/t1;->f:Ljava/util/Map;

    if-eqz v2, :cond_3

    .line 39
    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 40
    :cond_3
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 41
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    const-string v2, "int-origin"

    const-string v3, "im"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    invoke-static {v1}, Lcom/inmobi/media/jm;->d(Ljava/util/Map;)V

    .line 44
    invoke-static {v1}, Lcom/inmobi/media/jm;->f(Ljava/util/Map;)V

    .line 45
    sget-object v2, Lcom/inmobi/media/k2;->c:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 46
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 47
    new-instance v3, Lorg/json/JSONArray;

    .line 48
    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 49
    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    const-string v3, "u-r-crid"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_4
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 52
    iget-object v2, v2, Lcom/inmobi/media/t1;->d:Ljava/lang/String;

    .line 53
    const-string v3, "others"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 54
    const-string v2, "M10N_CONTEXT_OTHER"

    goto :goto_0

    .line 56
    :cond_5
    const-string v2, "M10N_CONTEXT_ACTIVITY"

    .line 59
    :goto_0
    const-string v3, "m10n_context"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v2, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->s()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_9

    .line 61
    sget-boolean v2, Lcom/inmobi/media/ie;->e:Z

    if-eqz v2, :cond_6

    move-object v2, v3

    goto :goto_2

    .line 64
    :cond_6
    sget-object v2, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    if-eqz v2, :cond_7

    goto :goto_2

    .line 65
    :cond_7
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v2, :cond_8

    move-object v2, v3

    goto :goto_1

    .line 66
    :cond_8
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v4, "display_info_store"

    invoke-static {v2, v4}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v2

    .line 67
    iget-object v2, v2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "gesture_margin"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 68
    :goto_1
    sput-object v2, Lcom/inmobi/media/ie;->c:Ljava/lang/String;

    :goto_2
    if-eqz v2, :cond_9

    .line 69
    const-string v4, "d-device-gesture-margins"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    :cond_9
    sget-object v2, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v4, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {v2, v4}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 71
    check-cast v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 72
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getExt()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 73
    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v4

    if-lez v4, :cond_a

    .line 74
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "im-ext"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :cond_a
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 76
    iget-object v2, v2, Lcom/inmobi/media/t1;->b:Ljava/util/Map;

    if-eqz v2, :cond_c

    .line 77
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_b

    .line 78
    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    .line 79
    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 81
    :cond_c
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 82
    invoke-static {v2}, Lcom/inmobi/media/cd;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_d

    .line 83
    sget-object v2, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v6, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v2, v6}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v2

    .line 84
    check-cast v2, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 85
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/AdConfig;->isCCTEnabled()Z

    move-result v2

    if-eqz v2, :cond_d

    move v2, v5

    goto :goto_4

    :cond_d
    move v2, v4

    .line 86
    :goto_4
    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    .line 87
    const-string v6, "cct-enabled"

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    iget-object v2, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 89
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    iget-object v2, v2, Lcom/inmobi/media/t1;->e:Ljava/lang/String;

    if-eqz v2, :cond_e

    .line 91
    invoke-static {v2}, Lcom/inmobi/media/jm;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 92
    invoke-virtual {v6}, Lorg/json/JSONObject;->length()I

    move-result v6

    if-lez v6, :cond_e

    .line 95
    invoke-static {v2}, Lcom/inmobi/media/jm;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    const-string v6, "audioObject"

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    :cond_e
    sget-object v2, Lcom/inmobi/media/d40;->a:Lcom/inmobi/media/d40;

    invoke-static {}, Lcom/inmobi/media/d40;->b()Ljava/util/LinkedHashMap;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 98
    :cond_f
    sget-object v2, Lcom/inmobi/media/h90;->a:Ljava/util/Set;

    iget-object v2, p0, Lcom/inmobi/media/v1;->b:Lcom/inmobi/media/kf0;

    .line 99
    invoke-static {}, Lcom/inmobi/media/j30;->d()Z

    move-result v6

    if-eqz v6, :cond_10

    .line 100
    const-string v6, "1"

    goto :goto_5

    .line 102
    :cond_10
    const-string v6, "0"

    .line 103
    :goto_5
    const-string v7, "u-age-restricted"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 104
    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    .line 105
    invoke-interface {v0, v6}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 106
    invoke-static {p1, v2}, Lcom/inmobi/media/yf0;->a(Lcom/inmobi/media/g4;Lcom/inmobi/media/kf0;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 107
    invoke-static {p1}, Lcom/inmobi/media/ak;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 108
    invoke-static {p1}, Lcom/inmobi/media/ck;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 109
    invoke-static {}, Lcom/inmobi/media/j30;->b()Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 110
    invoke-interface {v2, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-virtual {p1, v2}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 112
    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 113
    sget-object v2, Lcom/inmobi/media/xq;->a:Lcom/inmobi/media/xq;

    invoke-static {p1}, Lcom/inmobi/media/xq;->a(Lcom/inmobi/media/g4;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 114
    invoke-static {p1}, Lcom/inmobi/media/h8;->a(Lcom/inmobi/media/g4;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 115
    sget-object v2, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    .line 116
    iget-object v2, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v6, "d-app-set-id"

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 117
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_6

    .line 118
    :cond_11
    sget-object v2, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/google/android/gms/appset/AppSetIdInfo;->getId()Ljava/lang/String;

    move-result-object v3

    :cond_12
    if-nez v3, :cond_13

    .line 119
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_6

    .line 120
    :cond_13
    invoke-static {v6, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    new-array v3, v5, [Lkotlin/Pair;

    aput-object v2, v3, v4

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    .line 121
    invoke-virtual {p1, v2}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 122
    :goto_6
    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 123
    sget-object v2, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    iget-object v3, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v4, "d-t1"

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 125
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    goto :goto_7

    .line 127
    :cond_14
    invoke-static {}, Lcom/inmobi/media/ud;->p()Ljava/util/HashMap;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 128
    invoke-virtual {p1, v3}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 129
    :goto_7
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 130
    iget-object v3, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v4, "n-h-id"

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 131
    sget-object v3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v3, :cond_15

    .line 132
    new-instance v4, Lcom/inmobi/media/wy;

    invoke-direct {v4, v3}, Lcom/inmobi/media/wy;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p1}, Lcom/inmobi/media/wy;->a(Lcom/inmobi/media/g4;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 135
    :cond_15
    sget-object v3, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    .line 136
    iget-boolean v3, p1, Lcom/inmobi/media/g4;->a:Z

    if-eqz v3, :cond_16

    .line 137
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "anonymisation"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    iget-object v3, p1, Lcom/inmobi/media/g4;->b:Ljava/util/List;

    .line 139
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    const-string v4, "reason"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    :cond_16
    invoke-virtual {p1, v0}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    .line 141
    invoke-static {}, Lcom/inmobi/media/r5;->a()Z

    move-result p1

    if-nez p1, :cond_17

    .line 142
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    goto :goto_8

    .line 144
    :cond_17
    sget-object p1, Lcom/inmobi/media/r5;->a:Lcom/google/android/gms/appset/AppSetIdInfo;

    const-string v3, "d-app-set-scope"

    if-eqz p1, :cond_18

    .line 145
    invoke-virtual {p1}, Lcom/google/android/gms/appset/AppSetIdInfo;->getScope()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_1a

    .line 146
    :cond_18
    sget-object p1, Lcom/inmobi/media/r5;->b:Ljava/lang/String;

    if-eqz p1, :cond_19

    .line 147
    invoke-static {v3, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object p1

    goto :goto_8

    .line 148
    :cond_19
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    .line 149
    :cond_1a
    :goto_8
    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 150
    invoke-static {}, Lcom/inmobi/media/fc;->e()Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 151
    invoke-static {}, Lcom/inmobi/media/fc;->d()Ljava/lang/String;

    move-result-object p1

    .line 152
    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 153
    sget-object p1, Lcom/inmobi/media/fc;->h:Ljava/lang/String;

    .line 154
    const-string v3, "ik"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    invoke-static {}, Lcom/inmobi/media/fc;->d()Ljava/lang/String;

    move-result-object p1

    const-string v3, "c_data"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget p1, Lcom/inmobi/media/fc;->e:I

    .line 157
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v3, "aKV"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    :cond_1b
    sget-byte p1, Lcom/inmobi/media/l5;->g:B

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 159
    const-string v3, "u-appsecure"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-object p1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v3, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p1, v3}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p1

    .line 161
    check-cast p1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 162
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getPublisherConfig()Lcom/inmobi/media/core/config/models/SignalsConfig$PublisherConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/SignalsConfig$PublisherConfig;->getEnableMCO()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 163
    sget-object p1, Lcom/inmobi/media/d30;->a:Lcom/inmobi/media/d30;

    .line 164
    invoke-virtual {p1, v5, v5, v5, v5}, Lcom/inmobi/media/d30;->a(ZZZZ)Lorg/json/JSONObject;

    move-result-object p1

    .line 165
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v3

    if-lez v3, :cond_1c

    .line 166
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "extData"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    :cond_1c
    invoke-static {v1}, Lcom/inmobi/media/jm;->a(Ljava/util/Map;)V

    .line 168
    iget-object p1, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 169
    iget-boolean p1, p1, Lcom/inmobi/media/t1;->h:Z

    .line 170
    sget-object v3, Lcom/inmobi/media/l5;->f:Ljava/util/HashMap;

    .line 171
    invoke-interface {v1, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 172
    invoke-virtual {v2, p1}, Lcom/inmobi/media/ud;->a(Z)Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 173
    invoke-static {}, Lcom/inmobi/media/fk;->a()Ljava/util/HashMap;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 174
    invoke-static {v1}, Lcom/inmobi/media/jm;->c(Ljava/util/Map;)V

    .line 175
    invoke-static {v1}, Lcom/inmobi/media/jm;->b(Ljava/util/Map;)V

    .line 176
    invoke-static {}, Lcom/inmobi/media/yg;->b()Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 178
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "consentObject"

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    :cond_1d
    iget-object p1, p0, Lcom/inmobi/media/v1;->c:Lcom/inmobi/media/t1;

    .line 180
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 181
    invoke-static {v1}, Lcom/inmobi/media/h50;->b(Ljava/util/Map;)V

    .line 182
    iget-object p1, p0, Lcom/inmobi/media/v1;->e:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1e

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "AdNetworkRequest"

    invoke-virtual {p1, v2, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    :cond_1e
    new-instance v3, Lcom/inmobi/media/ay;

    .line 185
    iget-object v4, p0, Lcom/inmobi/media/jm;->a:Ljava/lang/String;

    .line 186
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 187
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object p1

    const-string v1, "User-Agent"

    invoke-interface {v5, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget-object v6, p0, Lcom/inmobi/media/v1;->d:Lcom/inmobi/media/ze0;

    .line 189
    new-instance v7, Lcom/inmobi/media/ah;

    .line 191
    iget-boolean p1, p0, Lcom/inmobi/media/v1;->f:Z

    .line 192
    invoke-direct {v7, v0, p1}, Lcom/inmobi/media/ah;-><init>(Ljava/util/Map;I)V

    const/4 v8, 0x0

    const/16 v9, 0x30

    .line 193
    invoke-direct/range {v3 .. v9}, Lcom/inmobi/media/ay;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Lcom/inmobi/media/t70;Lcom/inmobi/media/z70;I)V

    return-object v3

    .line 194
    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Account Id cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
