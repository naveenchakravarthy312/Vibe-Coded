.class public final Lcom/inmobi/media/tz;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static a:Lcom/inmobi/media/sz;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/inmobi/media/lp;
    .locals 2

    .line 20
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 21
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "telemetry_once_per_app_version_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Lcom/inmobi/media/sz;
    .locals 3

    if-nez p0, :cond_0

    .line 22
    const-string p0, ""

    .line 23
    :cond_0
    sget-object v0, Lcom/inmobi/media/tz;->a:Lcom/inmobi/media/sz;

    if-nez v0, :cond_4

    .line 24
    :try_start_0
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "app_version"

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 26
    :cond_1
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 27
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/inmobi/media/lp;->a(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 28
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 29
    :cond_2
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    :goto_0
    invoke-static {v1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 35
    new-instance v1, Lcom/inmobi/media/sz;

    invoke-direct {v1, p0, v0}, Lcom/inmobi/media/sz;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    .line 39
    sput-object v1, Lcom/inmobi/media/tz;->a:Lcom/inmobi/media/sz;

    move-object v0, v1

    goto :goto_1

    .line 43
    :cond_3
    invoke-static {p0}, Lcom/inmobi/media/tz;->b(Ljava/lang/String;)Lcom/inmobi/media/sz;

    move-result-object v0

    goto :goto_1

    .line 44
    :catch_0
    invoke-static {p0}, Lcom/inmobi/media/tz;->b(Ljava/lang/String;)Lcom/inmobi/media/sz;

    move-result-object v0

    .line 45
    :cond_4
    :goto_1
    iget-object v1, v0, Lcom/inmobi/media/sz;->a:Ljava/lang/String;

    .line 46
    invoke-static {v1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    .line 50
    :cond_5
    invoke-static {p0}, Lcom/inmobi/media/tz;->b(Ljava/lang/String;)Lcom/inmobi/media/sz;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/tz$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/inmobi/media/tz$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function0;)V

    .line 2
    invoke-static {p1}, Lcom/inmobi/media/tz;->a(Ljava/lang/String;)Lcom/inmobi/media/sz;

    move-result-object p1

    .line 3
    iget-object p2, p1, Lcom/inmobi/media/sz;->b:Ljava/util/Set;

    .line 4
    invoke-interface {p2, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 9
    :cond_1
    iget-object p2, p1, Lcom/inmobi/media/sz;->b:Ljava/util/Set;

    .line 10
    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 11
    sput-object p1, Lcom/inmobi/media/tz;->a:Lcom/inmobi/media/sz;

    .line 12
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 13
    iget-object p2, p1, Lcom/inmobi/media/sz;->a:Ljava/lang/String;

    .line 14
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 15
    const-string v0, "app_version"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p2, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 16
    :cond_2
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 17
    iget-object p1, p1, Lcom/inmobi/media/sz;->b:Ljava/util/Set;

    .line 18
    invoke-virtual {p0, p1}, Lcom/inmobi/media/lp;->b(Ljava/util/Set;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static final a(Lkotlin/jvm/functions/Function0;)Z
    .locals 0

    .line 19
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public static b(Ljava/lang/String;)Lcom/inmobi/media/sz;
    .locals 5

    .line 1
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    const-string v1, "app_version"

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 2
    :cond_0
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "reported_events"

    invoke-virtual {v0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 4
    :cond_1
    new-instance v0, Lcom/inmobi/media/sz;

    .line 6
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 7
    invoke-direct {v0, p0, v2}, Lcom/inmobi/media/sz;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    .line 8
    sput-object v0, Lcom/inmobi/media/tz;->a:Lcom/inmobi/media/sz;

    .line 9
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object v3

    if-eqz v3, :cond_2

    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v4, 0x0

    .line 10
    invoke-virtual {v3, v1, p0, v4}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 11
    :cond_2
    invoke-static {}, Lcom/inmobi/media/tz;->a()Lcom/inmobi/media/lp;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0, v2}, Lcom/inmobi/media/lp;->b(Ljava/util/Set;)V

    :cond_3
    return-object v0
.end method
