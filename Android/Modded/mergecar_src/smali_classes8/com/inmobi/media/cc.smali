.class public final Lcom/inmobi/media/cc;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ob;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/core/config/models/Config;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    monitor-enter p0

    .line 3
    :try_start_0
    sget-object p1, Lcom/inmobi/media/fc;->a:Lcom/inmobi/media/fc;

    .line 4
    const-class v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 5
    sget-object v1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    invoke-virtual {v1, v0}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 6
    check-cast v0, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 7
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAK()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/inmobi/media/we;->a(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/fc;->g:[B

    .line 8
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 9
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "c_data_store"

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 10
    sget v2, Lcom/inmobi/media/fc;->e:I

    .line 11
    const-class v3, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 12
    invoke-virtual {v1, v3}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v3

    .line 13
    check-cast v3, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 14
    invoke-virtual {v3}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAKV()I

    move-result v3

    if-eq v3, v2, :cond_0

    .line 15
    const-class v2, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 16
    invoke-virtual {v1, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v1

    .line 17
    check-cast v1, Lcom/inmobi/media/core/config/models/SignalsConfig;

    .line 18
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/SignalsConfig;->getAKV()I

    move-result v1

    sput v1, Lcom/inmobi/media/fc;->e:I

    .line 19
    const-string v1, "akv"

    sget v2, Lcom/inmobi/media/fc;->e:I

    const/4 v3, 0x0

    .line 20
    invoke-virtual {v0, v1, v2, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 21
    invoke-virtual {p1}, Lcom/inmobi/media/fc;->f()V

    .line 22
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
