.class public final Lcom/inmobi/media/wy;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Ljava/lang/String;

.field public c:Z

.field public final d:Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/wy;->a:Landroid/content/Context;

    .line 3
    const-string p1, ""

    iput-object p1, p0, Lcom/inmobi/media/wy;->b:Ljava/lang/String;

    .line 4
    sget-object p1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p1

    .line 5
    check-cast p1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getNovatiqConfig()Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/wy;->d:Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;

    .line 9
    invoke-virtual {p0}, Lcom/inmobi/media/wy;->a()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v1, 0x20

    const/16 v2, 0x5f

    const/4 v3, 0x0

    .line 102
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_app"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/wy;Ljava/lang/Throwable;)Lkotlin/Unit;
    .locals 0

    if-nez p1, :cond_0

    .line 96
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 100
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/g4;)Ljava/util/Map;
    .locals 4

    .line 1
    iget-object v0, p1, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v1, "n-h-id"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 3
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/wy;->c:Z

    if-nez v0, :cond_1

    .line 5
    new-instance v0, Lcom/inmobi/media/uy;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/inmobi/media/uy;-><init>(Ljava/util/Map;)V

    goto :goto_0

    .line 8
    :cond_1
    new-instance v0, Lcom/inmobi/media/uy;

    iget-object v2, p0, Lcom/inmobi/media/wy;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Lkotlin/Pair;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {v2}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/inmobi/media/uy;-><init>(Ljava/util/Map;)V

    .line 9
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/uy;->a:Ljava/util/Map;

    .line 10
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 11
    invoke-virtual {p1, v0}, Lcom/inmobi/media/g4;->a(Ljava/util/Map;)V

    return-object v0
.end method

.method public final a()V
    .locals 14

    .line 12
    sget-object v0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    .line 13
    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v0

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    const-string v1, "n-h-id"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 15
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/wy;->a:Landroid/content/Context;

    .line 16
    iget-object v1, p0, Lcom/inmobi/media/wy;->d:Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;->isNovatiqEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 17
    :cond_1
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/telephony/TelephonyManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v0, Landroid/telephony/TelephonyManager;

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_3

    .line 18
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    :cond_3
    const-string v0, ""

    .line 19
    :cond_4
    iget-object v1, p0, Lcom/inmobi/media/wy;->d:Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;->getCarrierNames()Ljava/util/List;

    move-result-object v1

    .line 47
    instance-of v3, v1, Ljava/util/Collection;

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto/16 :goto_3

    .line 48
    :cond_5
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    .line 49
    invoke-static {v0, v3, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 50
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/wy;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/inmobi/media/wy;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    iput-boolean v4, p0, Lcom/inmobi/media/wy;->c:Z

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    :goto_1
    const/16 v7, 0x28

    if-ge v6, v7, :cond_8

    .line 60
    const-string v7, "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxxxxxx"

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x78

    if-ne v7, v8, :cond_7

    const/16 v7, 0x10

    .line 62
    invoke-virtual {v3, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    .line 63
    invoke-static {v8, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v7

    .line 64
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 66
    :cond_7
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 69
    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 70
    iput-object v1, p0, Lcom/inmobi/media/wy;->b:Ljava/lang/String;

    .line 71
    new-instance v3, Lcom/inmobi/media/vy;

    invoke-direct {v3, v1, v0}, Lcom/inmobi/media/vy;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    new-instance v0, Lcom/inmobi/media/xy;

    iget-object v1, p0, Lcom/inmobi/media/wy;->d:Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;

    invoke-direct {v0, v1, v3}, Lcom/inmobi/media/xy;-><init>(Lcom/inmobi/media/core/config/models/SignalsConfig$NovatiqConfig;Lcom/inmobi/media/vy;)V

    .line 73
    new-instance v6, Lcom/inmobi/media/yx;

    .line 74
    iget-object v7, v0, Lcom/inmobi/media/e7;->a:Ljava/lang/String;

    .line 75
    invoke-static {}, Lcom/inmobi/media/k80;->b()Ljava/lang/String;

    move-result-object v1

    const-string v3, "User-Agent"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/inmobi/media/h50;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v8

    .line 77
    iget-object v1, v0, Lcom/inmobi/media/xy;->b:Lcom/inmobi/media/vy;

    .line 78
    iget-object v1, v1, Lcom/inmobi/media/vy;->a:Ljava/lang/String;

    .line 79
    const-string v3, "sptoken"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 80
    iget-object v3, v0, Lcom/inmobi/media/xy;->b:Lcom/inmobi/media/vy;

    .line 81
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    const-string v3, "sspid"

    const-string v9, "i6i"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 83
    iget-object v9, v0, Lcom/inmobi/media/xy;->b:Lcom/inmobi/media/vy;

    .line 84
    iget-object v9, v9, Lcom/inmobi/media/vy;->b:Ljava/lang/String;

    .line 85
    const-string v10, "ssphost"

    invoke-static {v10, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 86
    iget-object v0, v0, Lcom/inmobi/media/xy;->b:Lcom/inmobi/media/vy;

    .line 87
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    const-string v0, "pubid"

    const-string v10, "inmobi"

    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v10, 0x4

    new-array v10, v10, [Lkotlin/Pair;

    aput-object v1, v10, v5

    aput-object v3, v10, v4

    const/4 v1, 0x2

    aput-object v9, v10, v1

    const/4 v1, 0x3

    aput-object v0, v10, v1

    .line 89
    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    const/4 v12, 0x0

    const/16 v13, 0x34

    const/4 v9, 0x0

    const/4 v11, 0x0

    .line 90
    invoke-direct/range {v6 .. v13}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 91
    sget-object v0, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hm;

    .line 92
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    sget-object v7, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 94
    new-instance v10, Lcom/inmobi/media/gm;

    invoke-direct {v10, v0, v6, v2}, Lcom/inmobi/media/gm;-><init>(Lcom/inmobi/media/hm;Lcom/inmobi/media/cy;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v0

    .line 95
    new-instance v1, Lcom/inmobi/media/wy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/wy$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/wy;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/Deferred;->invokeOnCompletion(Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/DisposableHandle;

    :catch_0
    :cond_9
    :goto_3
    return-void
.end method
