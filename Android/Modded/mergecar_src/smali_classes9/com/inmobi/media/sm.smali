.class public abstract Lcom/inmobi/media/sm;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Ljava/lang/Object;

.field public static final b:Ljava/lang/Object;

.field public static c:Z

.field public static d:Z

.field public static e:Lorg/json/JSONObject;

.field public static f:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/inmobi/media/sm;->a:Ljava/lang/Object;

    .line 2
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/inmobi/media/sm;->b:Ljava/lang/Object;

    return-void
.end method

.method public static final a()Lorg/json/JSONObject;
    .locals 7

    .line 30
    const-string v0, "publisherProvidedUnifiedIdInitialised after initialising "

    const-string v1, "Exception caught in getPublisherProvidedUnifiedIds : "

    const-string v2, "Exception caught in getPublisherProvidedUnifiedIds : "

    const-string v3, "publisherProvidedUnifiedIdInitialised initialised "

    sget-object v4, Lcom/inmobi/media/sm;->b:Ljava/lang/Object;

    monitor-enter v4

    .line 33
    :try_start_0
    sget-boolean v5, Lcom/inmobi/media/sm;->d:Z

    if-eqz v5, :cond_0

    .line 36
    sget-object v0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    sget-object v0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    return-object v0

    :cond_0
    const/4 v3, 0x1

    .line 40
    :try_start_1
    sput-boolean v3, Lcom/inmobi/media/sm;->d:Z

    .line 41
    sget-object v3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 42
    sget-object v6, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v6, "unified_id_info_store"

    invoke-static {v3, v6}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v3

    .line 43
    const-string v6, "publisher_provided_unified_id"

    .line 44
    iget-object v3, v3, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    :cond_1
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v3, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 54
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_0

    :catch_1
    move-exception v1

    .line 55
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    :goto_0
    sget-object v1, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    sget-object v0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v4

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0
.end method

.method public static final a(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "setPublisherProvidedUnifiedId "

    .line 1
    sget-object v1, Lcom/inmobi/media/sm;->b:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    if-eqz p0, :cond_1

    .line 4
    :try_start_0
    sget-object v3, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    const-string v3, "ufid"

    .line 5
    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v4

    .line 6
    iget-object v4, v4, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x0

    .line 7
    sput-object p0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    .line 8
    sput-boolean v2, Lcom/inmobi/media/sm;->d:Z

    .line 9
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez p0, :cond_0

    goto :goto_0

    .line 10
    :cond_0
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "unified_id_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "publisher_provided_unified_id"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    :goto_0
    monitor-exit v1

    return-void

    .line 15
    :cond_1
    :try_start_1
    sget-object v3, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    sput-object p0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    .line 18
    sput-boolean v2, Lcom/inmobi/media/sm;->d:Z

    .line 19
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_3

    .line 20
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "unified_id_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    .line 21
    sget-object v0, Lcom/inmobi/media/sm;->f:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    .line 22
    const-string v0, "publisher_provided_unified_id"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    goto :goto_1

    .line 25
    :cond_2
    const-string v2, "publisher_provided_unified_id"

    .line 26
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    .line 27
    invoke-virtual {p0, v2, v0, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 28
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    :cond_3
    :goto_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0
.end method

.method public static final b()Lorg/json/JSONObject;
    .locals 5

    .line 1
    const-string v0, "Exception caught in getUnifiedIds : "

    sget-object v1, Lcom/inmobi/media/sm;->a:Ljava/lang/Object;

    monitor-enter v1

    .line 2
    :try_start_0
    sget-boolean v2, Lcom/inmobi/media/sm;->c:Z

    if-eqz v2, :cond_0

    .line 3
    sget-object v0, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :cond_0
    const/4 v2, 0x1

    .line 5
    :try_start_1
    sput-boolean v2, Lcom/inmobi/media/sm;->c:Z

    .line 6
    sget-object v2, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 7
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v4, "unified_id_info_store"

    invoke-static {v2, v4}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v2

    const-string v4, "ufids"

    .line 8
    iget-object v2, v2, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    goto :goto_1

    .line 9
    :cond_1
    :try_start_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v3, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 11
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 13
    :goto_0
    sget-object v0, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v1

    return-object v0

    .line 14
    :cond_2
    :goto_1
    monitor-exit v1

    return-object v3

    :catchall_0
    move-exception v0

    .line 21
    monitor-exit v1

    throw v0
.end method

.method public static final b(Lorg/json/JSONObject;)V
    .locals 5

    .line 22
    sget-object v0, Lcom/inmobi/media/sm;->a:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    .line 25
    :try_start_0
    sget-object v2, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    const-string v2, "ufid"

    .line 26
    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v3

    .line 27
    iget-object v3, v3, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x0

    .line 28
    sput-object p0, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;

    .line 29
    sput-boolean v1, Lcom/inmobi/media/sm;->c:Z

    .line 30
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez p0, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "unified_id_info_store"

    invoke-static {p0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    const-string v2, "ufids"

    invoke-virtual {v1, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 32
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 33
    const-string v1, "InMobi_unifiedId"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 34
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    :goto_0
    monitor-exit v0

    return-void

    .line 37
    :cond_1
    :try_start_1
    sput-object p0, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;

    .line 38
    sput-boolean v1, Lcom/inmobi/media/sm;->c:Z

    .line 39
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_4

    .line 40
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "unified_id_info_store"

    invoke-static {p0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 41
    sget-object v2, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;

    if-nez v2, :cond_2

    .line 42
    const-string v2, "ufids"

    invoke-virtual {v1, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    goto :goto_1

    .line 44
    :cond_2
    const-string v3, "ufids"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    .line 45
    invoke-virtual {v1, v3, v2, v4}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 46
    :goto_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 47
    sget-object v1, Lcom/inmobi/media/sm;->e:Lorg/json/JSONObject;

    if-nez v1, :cond_3

    .line 48
    const-string v1, "InMobi_unifiedId"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 50
    :cond_3
    const-string v2, "InMobi_unifiedId"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 52
    :goto_2
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
