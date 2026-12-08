.class public abstract Lcom/inmobi/media/jf0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static a:Lcom/inmobi/media/c4;


# direct methods
.method public static a()V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Lcom/inmobi/media/jf0;->c()V

    .line 2
    invoke-static {}, Lcom/inmobi/media/jf0;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered an unexpected error while initializing the UID helper component; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method public static a(Z)V
    .locals 1

    .line 7
    sget-object v0, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 8
    iput-object p0, v0, Lcom/inmobi/media/c4;->a:Ljava/lang/String;

    return-void

    .line 9
    :cond_1
    iget-object p0, v0, Lcom/inmobi/media/c4;->a:Ljava/lang/String;

    if-nez p0, :cond_2

    .line 10
    new-instance p0, Lcom/inmobi/media/jf0$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/inmobi/media/jf0$$ExternalSyntheticLambda0;-><init>()V

    sget-object v0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 168
    sget-object v0, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_2
    :goto_0
    return-void
.end method

.method public static b()V
    .locals 4

    .line 1
    const-string v0, "Publisher device Id is "

    :try_start_0
    sget-object v1, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    if-eqz v1, :cond_0

    .line 2
    iget-object v1, v1, Lcom/inmobi/media/c4;->a:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 3
    const-string v2, "jf0"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, v2, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered an unexpected error attempting to print the publisher test ID; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method public static c()V
    .locals 5

    .line 1
    const-string v0, "SDK encountered unexpected error in trying to set the advertising ID "

    :try_start_0
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v1, :cond_5

    .line 2
    new-instance v2, Lcom/inmobi/media/c4;

    invoke-direct {v2}, Lcom/inmobi/media/c4;-><init>()V

    .line 3
    sget-object v3, Lcom/inmobi/media/ig0;->a:Lcom/inmobi/media/ig0;

    invoke-static {}, Lcom/inmobi/media/ig0;->b()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v3, :cond_0

    goto/16 :goto_1

    .line 7
    :cond_0
    :try_start_1
    sget-object v3, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    const-string v3, "u-id-map"

    .line 8
    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v4

    .line 9
    iget-object v4, v4, Lcom/inmobi/media/g4;->c:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 10
    sput-object v4, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    return-void

    .line 13
    :cond_1
    invoke-static {v1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient;->getAdvertisingIdInfo(Landroid/content/Context;)Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    invoke-virtual {v1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->getId()Ljava/lang/String;

    move-result-object v3

    .line 15
    iput-object v3, v2, Lcom/inmobi/media/c4;->a:Ljava/lang/String;

    .line 16
    invoke-virtual {v1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->isLimitAdTrackingEnabled()Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/inmobi/media/c4;->a(Z)V

    .line 17
    sput-object v2, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    .line 18
    sget-object v1, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0

    .line 19
    :cond_2
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 20
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v3, "user_info_store"

    invoke-static {v1, v3}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 21
    const-string v3, "user_age_restricted"

    .line 22
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 23
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 24
    sput-object v1, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    .line 28
    :cond_3
    sget-object v1, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_0
    move v2, v1

    :cond_4
    if-eqz v2, :cond_5

    .line 29
    sget-object v1, Lcom/inmobi/media/jf0;->a:Lcom/inmobi/media/c4;

    if-eqz v1, :cond_5

    .line 30
    iput-object v4, v1, Lcom/inmobi/media/c4;->a:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 31
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 38
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in setting the advertising ID; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_5
    :goto_1
    return-void
.end method

.method public static final d()V
    .locals 0

    .line 1
    invoke-static {}, Lcom/inmobi/media/jf0;->c()V

    return-void
.end method
