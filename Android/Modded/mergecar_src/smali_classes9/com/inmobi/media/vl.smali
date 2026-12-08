.class public abstract Lcom/inmobi/media/vl;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lkotlin/Lazy;

.field public static final b:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vl$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/inmobi/media/vl$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/vl;->a:Lkotlin/Lazy;

    .line 6
    new-instance v0, Lcom/inmobi/media/vl$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/inmobi/media/vl$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/vl;->b:Lkotlin/Lazy;

    return-void
.end method

.method public static final a()Lcom/inmobi/media/kl;
    .locals 5

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "ad_quality_db"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, image_location TEXT NOT NULL, sdk_model_result TEXT, beacon_url TEXT NOT NULL, extras TEXT)"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "click"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, pending_attempts INTEGER NOT NULL, url TEXT NOT NULL, ping_in_webview TEXT NOT NULL, follow_redirect TEXT NOT NULL, ts TEXT NOT NULL, track_extras TEXT, created_ts TEXT NOT NULL )"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "config_db"

    const-string v4, "(config_value TEXT NOT NULL,config_type TEXT NOT NULL,update_ts INTEGER DEFAULT 0,UNIQUE(config_type))"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 6
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "c_data"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, e_data TEXT NOT NULL, timestamp INTEGER NOT NULL )"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "crash"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, componentType TEXT NOT NULL, eventId TEXT NOT NULL, eventType TEXT NOT NULL, payload TEXT NOT NULL, ts TEXT NOT NULL)"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "logs_v2"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, filename TEXT NOT NULL, saveTimestamp INTEGER NOT NULL, retryCount INTEGER NOT NULL, hasLoggerFinished INTEGER NOT NULL, checkpoints INTEGER NOT NULL,lastRetryTimestamp INTEGER NOT NULL )"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "pings"

    const-string v4, "(id TEXT PRIMARY KEY,url TEXT NOT NULL,headers TEXT,allow_redirects TEXT NOT NULL,priority TEXT NOT NULL,ack_required TEXT NOT NULL,time_created INTEGER NOT NULL,owner TEXT NOT NULL,retry_count INTEGER DEFAULT 0,retryAfter INTEGER DEFAULT 0,telemetry_metadata TEXT,status TEXT)"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 10
    new-instance v2, Lcom/inmobi/media/vd0;

    const-string v3, "telemetry"

    const-string v4, "(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, eventType TEXT NOT NULL, payload TEXT NOT NULL, eventSource TEXT NOT NULL, ts TEXT NOT NULL)"

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/vd0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    sget-object v2, Lcom/inmobi/media/vl;->b:Lkotlin/Lazy;

    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v2, Ljava/util/concurrent/ExecutorService;

    .line 12
    new-instance v3, Lcom/inmobi/media/gd;

    .line 17
    invoke-static {}, Lcom/inmobi/media/hp;->a()I

    move-result v4

    .line 18
    invoke-direct {v3, v0, v1, v4, v2}, Lcom/inmobi/media/gd;-><init>(Landroid/content/Context;Ljava/util/ArrayList;ILjava/util/concurrent/ExecutorService;)V

    .line 27
    new-instance v0, Lcom/inmobi/media/kl;

    invoke-direct {v0, v3}, Lcom/inmobi/media/kl;-><init>(Lcom/inmobi/media/gd;)V

    .line 28
    new-instance v1, Lcom/inmobi/media/km;

    invoke-direct {v1, v3}, Lcom/inmobi/media/km;-><init>(Lcom/inmobi/media/gd;)V

    .line 29
    new-instance v2, Lcom/inmobi/media/ul;

    invoke-direct {v2, v1, v3}, Lcom/inmobi/media/ul;-><init>(Lcom/inmobi/media/km;Lcom/inmobi/media/gd;)V

    iput-object v2, v0, Lcom/inmobi/media/kl;->a:Lcom/inmobi/media/ul;

    .line 30
    :try_start_0
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iput-object v1, v2, Lcom/inmobi/media/ul;->c:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    :catch_0
    :try_start_1
    iget-object v1, v2, Lcom/inmobi/media/ul;->a:Lcom/inmobi/media/km;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iput-object v1, v2, Lcom/inmobi/media/ul;->d:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 44
    :catch_1
    iget-object v1, v2, Lcom/inmobi/media/ul;->b:Lcom/inmobi/media/gd;

    .line 45
    iget-object v1, v1, Lcom/inmobi/media/gd;->d:Ljava/util/concurrent/ExecutorService;

    .line 46
    invoke-static {v1}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/Executor;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    iput-object v1, v2, Lcom/inmobi/media/ul;->e:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object v0
.end method

.method public static final b()Lcom/inmobi/media/ul;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/vl;->a:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/kl;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/kl;->a:Lcom/inmobi/media/ul;

    if-nez v0, :cond_0

    .line 3
    const-string v0, "_inmobiDatabaseHelper"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    return-object v0
.end method

.method public static final c()Ljava/util/concurrent/ExecutorService;
    .locals 3

    .line 1
    new-instance v0, Lcom/inmobi/media/om;

    .line 2
    const-string v1, "db.transactionExecutor"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/om;-><init>(Ljava/lang/String;Z)V

    .line 3
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    return-object v0
.end method
