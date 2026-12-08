.class public abstract Lcom/inmobi/media/cn;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lkotlin/Lazy;

.field public static final b:Lcom/inmobi/media/bn;

.field public static final c:Lcom/inmobi/media/qd;

.field public static final d:Lcom/inmobi/media/sp;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/cn$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/cn$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 15
    new-instance v2, Lcom/inmobi/media/bn;

    invoke-direct {v2}, Lcom/inmobi/media/bn;-><init>()V

    sput-object v2, Lcom/inmobi/media/cn;->b:Lcom/inmobi/media/bn;

    .line 26
    new-instance v2, Lcom/inmobi/media/sp;

    invoke-static {}, Lcom/inmobi/media/cn;->a()Lcom/inmobi/media/core/config/models/CrashConfig;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/inmobi/media/sp;-><init>(Lcom/inmobi/media/core/config/models/CrashConfig;)V

    sput-object v2, Lcom/inmobi/media/cn;->d:Lcom/inmobi/media/sp;

    .line 27
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v2, :cond_0

    .line 28
    new-instance v3, Lcom/inmobi/media/qd;

    invoke-static {}, Lcom/inmobi/media/cn;->a()Lcom/inmobi/media/core/config/models/CrashConfig;

    move-result-object v4

    .line 29
    sget-object v5, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v5}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/lt;

    .line 30
    invoke-direct {v3, v2, v4, v5}, Lcom/inmobi/media/qd;-><init>(Landroid/content/Context;Lcom/inmobi/media/core/config/models/CrashConfig;Lcom/inmobi/media/lt;)V

    sput-object v3, Lcom/inmobi/media/cn;->c:Lcom/inmobi/media/qd;

    .line 31
    :cond_0
    invoke-static {}, Lcom/inmobi/media/cn;->a()Lcom/inmobi/media/core/config/models/CrashConfig;

    move-result-object v2

    .line 32
    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getReportSessionInfo()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    .line 33
    sget-object v2, Lcom/inmobi/media/rc;->d:Lcom/inmobi/media/rc;

    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 79
    :cond_1
    iget-object v2, v2, Lcom/inmobi/media/tc;->a:Ljava/lang/String;

    .line 80
    invoke-virtual {v5, v2, v0, v1, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    .line 81
    :goto_0
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 82
    :cond_2
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 83
    const-string v5, "s-cnt"

    invoke-virtual {v2, v5, v4, v4}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 84
    :cond_3
    :goto_1
    sget-object v2, Lcom/inmobi/media/yy;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getReportOOMInfo()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v2, 0x2

    .line 85
    new-array v2, v2, [Lcom/inmobi/media/tc;

    sget-object v5, Lcom/inmobi/media/sc;->d:Lcom/inmobi/media/sc;

    aput-object v5, v2, v4

    sget-object v4, Lcom/inmobi/media/qc;->d:Lcom/inmobi/media/qc;

    aput-object v4, v2, v3

    .line 86
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 157
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/tc;

    .line 158
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_2

    .line 203
    :cond_5
    iget-object v4, v4, Lcom/inmobi/media/tc;->a:Ljava/lang/String;

    .line 204
    invoke-virtual {v5, v4, v0, v1, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    goto :goto_2

    :cond_6
    :goto_3
    return-void
.end method

.method public static a()Lcom/inmobi/media/core/config/models/CrashConfig;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v1, Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 2
    check-cast v0, Lcom/inmobi/media/core/config/models/CrashConfig;

    return-object v0
.end method

.method public static a(Lcom/inmobi/media/e8;)V
    .locals 3

    .line 3
    sget-object v0, Lcom/inmobi/media/cn;->d:Lcom/inmobi/media/sp;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/sp;->a:Lcom/inmobi/media/core/config/models/CrashConfig;

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCatchConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CatchConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/CrashConfig$CatchConfig;->getEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    iget-object v1, v0, Lcom/inmobi/media/sp;->c:Lcom/inmobi/media/en;

    .line 9
    iget-object v1, v1, Lcom/inmobi/media/en;->b:Lcom/inmobi/media/g80;

    .line 10
    invoke-virtual {v1}, Lcom/inmobi/media/g80;->a()Z

    move-result v1

    if-nez v1, :cond_1

    :goto_0
    return-void

    .line 11
    :cond_1
    new-instance v1, Lcom/inmobi/media/op;

    const/4 v2, 0x0

    invoke-direct {v1, v0, p0, v2}, Lcom/inmobi/media/op;-><init>(Lcom/inmobi/media/sp;Lcom/inmobi/media/e8;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1}, Lcom/inmobi/media/sg0;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static a(Lorg/json/JSONObject;ZJ)V
    .locals 8

    .line 12
    invoke-static {}, Lcom/inmobi/media/cn;->a()Lcom/inmobi/media/core/config/models/CrashConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getReportSessionInfo()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 13
    :cond_1
    sget-object p1, Lcom/inmobi/media/rc;->d:Lcom/inmobi/media/rc;

    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_2

    goto :goto_1

    .line 49
    :cond_2
    iget-object v3, p1, Lcom/inmobi/media/tc;->a:Ljava/lang/String;

    .line 50
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    iget-object v4, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 128
    iget-object v5, p1, Lcom/inmobi/media/tc;->b:Ljava/lang/String;

    cmp-long v6, v3, v1

    const/4 v7, 0x1

    if-nez v6, :cond_3

    .line 129
    invoke-virtual {v0, v5, p2, p3, v7}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    goto :goto_1

    :cond_3
    sub-long/2addr p2, v3

    .line 131
    invoke-virtual {v0, v5, p2, p3, v7}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    .line 133
    :goto_1
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 134
    iget-object p1, p1, Lcom/inmobi/media/tc;->b:Ljava/lang/String;

    .line 135
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    iget-object p2, p2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {p2, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 213
    :cond_4
    const-string p1, "crashFreeSessionLength"

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 215
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_5

    .line 216
    iget-object p1, p1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string p3, "s-cnt"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 217
    :cond_5
    const-string p1, "crashFreeSessionCount"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-void
.end method

.method public static final b()Lcom/inmobi/media/an;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/an;

    invoke-static {}, Lcom/inmobi/media/vl;->b()Lcom/inmobi/media/ul;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/inmobi/media/an;-><init>(Lcom/inmobi/media/ul;)V

    return-object v0
.end method

.method public static c()V
    .locals 7

    .line 1
    invoke-static {}, Lcom/inmobi/media/cn;->a()Lcom/inmobi/media/core/config/models/CrashConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig;->getCrashConfig()Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/CrashConfig$CrashIncidentConfig;->getReportSessionInfo()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2
    invoke-static {}, Lcom/inmobi/media/fn;->a()Lcom/inmobi/media/lp;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v2, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v3, "s-cnt"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v2, v1

    .line 4
    invoke-virtual {v0, v3, v2, v4}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 5
    :cond_1
    :goto_0
    sget-object v0, Lcom/inmobi/media/cn;->c:Lcom/inmobi/media/qd;

    if-eqz v0, :cond_2

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/qd;->c:Ljava/util/List;

    .line 52
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/pd;

    .line 53
    invoke-virtual {v2}, Lcom/inmobi/media/pd;->a()V

    goto :goto_1

    .line 54
    :cond_2
    sget-object v0, Lcom/inmobi/media/cn;->d:Lcom/inmobi/media/sp;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    new-instance v2, Lcom/inmobi/media/pp;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/inmobi/media/pp;-><init>(Lcom/inmobi/media/sp;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Lcom/inmobi/media/sg0;->a(Lkotlin/jvm/functions/Function1;)V

    .line 56
    sget-object v2, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/lt;

    const/16 v3, 0x96

    const/16 v4, 0x97

    const/4 v5, 0x2

    const/16 v6, 0x98

    .line 57
    filled-new-array {v5, v1, v6, v3, v4}, [I

    move-result-object v1

    .line 59
    iget-object v0, v0, Lcom/inmobi/media/sp;->d:Lkotlin/jvm/functions/Function1;

    .line 60
    const-string v3, "IncidentReporting"

    invoke-virtual {v2, v1, v3, v0}, Lcom/inmobi/media/lt;->a([ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 61
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    sget-object v0, Lcom/inmobi/media/cn;->b:Lcom/inmobi/media/bn;

    const-string v1, "crashReporting"

    invoke-static {v1, v0}, Lcom/inmobi/media/ua;->a(Ljava/lang/String;Lcom/inmobi/media/ob;)V

    return-void
.end method
