.class public final Lcom/inmobi/media/x;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/x;

.field public static b:Landroid/media/AudioManager;

.field public static c:Lcom/inmobi/media/s;

.field public static final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final e:Ljava/util/concurrent/atomic/AtomicReference;

.field public static f:Lkotlinx/coroutines/Job;

.field public static final g:Lkotlinx/coroutines/CoroutineScope;

.field public static final h:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public static final i:Lkotlin/jvm/functions/Function1;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/inmobi/media/x;

    invoke-direct {v0}, Lcom/inmobi/media/x;-><init>()V

    sput-object v0, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/inmobi/media/x;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/inmobi/media/x;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 13
    new-instance v0, Lcom/inmobi/media/om;

    .line 14
    const-string v2, "AdAudioTrackerV2"

    invoke-direct {v0, v2, v1}, Lcom/inmobi/media/om;-><init>(Ljava/lang/String;Z)V

    .line 15
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    .line 16
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/x;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 21
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v0, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 22
    new-instance v0, Lcom/inmobi/media/x$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/inmobi/media/x$$ExternalSyntheticLambda4;-><init>()V

    sput-object v0, Lcom/inmobi/media/x;->i:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Landroid/content/Context;)Lkotlin/Unit;
    .locals 3

    .line 51
    sget-object v0, Lcom/inmobi/media/x;->c:Lcom/inmobi/media/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    .line 53
    new-instance v2, Lcom/inmobi/media/x$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/inmobi/media/x$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/inmobi/media/s;)V

    invoke-static {v2}, Lcom/inmobi/media/da;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    .line 55
    :cond_0
    sput-object v1, Lcom/inmobi/media/x;->c:Lcom/inmobi/media/s;

    .line 57
    :cond_1
    sget-object p0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 58
    :cond_2
    sget-object p0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/lt;

    .line 59
    sget-object v0, Lcom/inmobi/media/x;->i:Lkotlin/jvm/functions/Function1;

    .line 60
    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/lt;->a(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 61
    sput-object v1, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    .line 62
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Landroid/content/Context;Lcom/inmobi/media/s;)Lkotlin/Unit;
    .locals 0

    .line 63
    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/b8;)Lkotlin/Unit;
    .locals 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget p0, p0, Lcom/inmobi/media/b8;->a:I

    const/16 v0, 0x65

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p0, v0, :cond_2

    const/16 v0, 0x66

    if-eq p0, v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    sget-object p0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_1

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 3
    :cond_1
    sput-object v2, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    goto :goto_0

    .line 7
    :cond_2
    sget-object p0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    if-nez p0, :cond_5

    sget-object p0, Lcom/inmobi/media/x;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 8
    sget-object p0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v0, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {p0, v0}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p0

    .line 9
    check-cast p0, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 10
    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object p0

    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->getMuteChangeInterval()J

    move-result-wide v6

    const-wide/16 v3, 0x0

    cmp-long p0, v6, v3

    if-gtz p0, :cond_3

    goto :goto_0

    .line 14
    :cond_3
    sget-object p0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_4

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 15
    :cond_4
    sget-object v3, Lcom/inmobi/media/x;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Lcom/inmobi/media/w;

    invoke-direct {v8, v2}, Lcom/inmobi/media/w;-><init>(Lkotlin/coroutines/Continuation;)V

    const-wide/16 v4, 0x0

    invoke-static/range {v3 .. v8}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;JJLkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    move-result-object p0

    sput-object p0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    .line 16
    :cond_5
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a(Lcom/inmobi/media/am;)V
    .locals 5

    .line 17
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const-string v1, "AdAudioTrackerV2"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    .line 18
    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "Context is null. Cannot start audio volume tracking"

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_0
    invoke-static {v2}, Lcom/inmobi/media/x;->a(Ljava/lang/Float;)V

    return-void

    .line 22
    :cond_1
    new-instance v3, Lcom/inmobi/media/x$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0}, Lcom/inmobi/media/x$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/am;Landroid/content/Context;)V

    invoke-static {v3}, Lcom/inmobi/media/da;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    .line 35
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz p0, :cond_2

    .line 36
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error starting audio volume tracking - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, p0

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_2
    invoke-static {p0}, Lcom/inmobi/media/x;->b(Lcom/inmobi/media/am;)V

    .line 38
    invoke-static {v2}, Lcom/inmobi/media/x;->a(Ljava/lang/Float;)V

    :cond_3
    return-void
.end method

.method public static a(Lcom/inmobi/media/am;Landroid/content/Context;)V
    .locals 2

    .line 39
    new-instance v0, Lcom/inmobi/media/x$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/inmobi/media/x$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/inmobi/media/da;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object p1

    .line 49
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error cleaning up audio volume tracker - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "AdAudioTrackerV2"

    invoke-virtual {p0, v0, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/Float;)V
    .locals 4

    .line 67
    sget-object v0, Lcom/inmobi/media/x;->e:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Float;Ljava/lang/Float;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 68
    sget-object v0, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 69
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/inmobi/media/k;

    if-eqz v3, :cond_1

    if-eqz p0, :cond_0

    .line 71
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    .line 72
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(F)F

    move-result v1

    .line 73
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    :cond_0
    check-cast v3, Lcom/inmobi/media/k60;

    invoke-virtual {v3, v2}, Lcom/inmobi/media/k60;->a(Ljava/lang/Float;)V

    goto :goto_0

    .line 75
    :cond_1
    sget-object v2, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 78
    :cond_2
    sget-object p0, Lcom/inmobi/media/x;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 79
    invoke-static {v2}, Lcom/inmobi/media/x;->b(Lcom/inmobi/media/am;)V

    :cond_3
    return-void
.end method

.method public static final b(Landroid/content/Context;Lcom/inmobi/media/s;)Lkotlin/Unit;
    .locals 0

    .line 45
    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/am;Landroid/content/Context;)Lkotlin/Unit;
    .locals 10

    .line 11
    sget-object v0, Lcom/inmobi/media/x;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    const-string v1, "AdAudioTrackerV2"

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    if-eqz p0, :cond_0

    .line 12
    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "Starting audio volume tracking"

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_0
    sget-object p0, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    if-nez p0, :cond_1

    .line 15
    const-string p0, "audio"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Landroid/media/AudioManager;

    .line 16
    sput-object p0, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    .line 19
    :cond_1
    sget-object p0, Lcom/inmobi/media/x;->a:Lcom/inmobi/media/x;

    .line 20
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v4, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v0, v4}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 21
    check-cast v0, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 22
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getMraid3Config()Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$Mraid3Config;->getMuteChangeInterval()J

    move-result-wide v7

    const-wide/16 v4, 0x0

    cmp-long v0, v7, v4

    if-gtz v0, :cond_2

    goto :goto_0

    .line 26
    :cond_2
    sget-object v0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_3

    invoke-static {v0, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 27
    :cond_3
    sget-object v4, Lcom/inmobi/media/x;->g:Lkotlinx/coroutines/CoroutineScope;

    new-instance v9, Lcom/inmobi/media/w;

    invoke-direct {v9, v3}, Lcom/inmobi/media/w;-><init>(Lkotlin/coroutines/Continuation;)V

    const-wide/16 v5, 0x0

    invoke-static/range {v4 .. v9}, Lcom/inmobi/media/ba;->a(Lkotlinx/coroutines/CoroutineScope;JJLkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/Job;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/x;->f:Lkotlinx/coroutines/Job;

    .line 28
    :goto_0
    sget-object v0, Lcom/inmobi/media/k80;->g:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/lt;

    const/16 v2, 0x66

    const/16 v3, 0x65

    .line 29
    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 31
    sget-object v3, Lcom/inmobi/media/x;->i:Lkotlin/jvm/functions/Function1;

    .line 32
    invoke-virtual {v0, v2, v1, v3}, Lcom/inmobi/media/lt;->a([ILjava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 33
    invoke-virtual {p0, p1}, Lcom/inmobi/media/x;->b(Landroid/content/Context;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :cond_4
    if-eqz p0, :cond_5

    .line 35
    check-cast p0, Lcom/inmobi/media/bm;

    const-string p1, "Audio volume tracking is already started"

    invoke-virtual {p0, v1, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :cond_5
    return-object v3
.end method

.method public static b(Lcom/inmobi/media/am;)V
    .locals 4

    .line 1
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 2
    sget-object v1, Lcom/inmobi/media/x;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    const-string v2, "AdAudioTrackerV2"

    if-eqz v1, :cond_1

    if-eqz p0, :cond_0

    .line 3
    move-object v1, p0

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "Stopping audio volume tracking"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    invoke-static {p0, v0}, Lcom/inmobi/media/x;->a(Lcom/inmobi/media/am;Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    .line 6
    move-object v1, p0

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "Audio volume tracking is already stopped"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    if-nez v0, :cond_4

    if-eqz p0, :cond_3

    .line 9
    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "Context is null. Cannot unregister volume receiver"

    invoke-virtual {p0, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p0, 0x0

    .line 10
    invoke-static {p0}, Lcom/inmobi/media/x;->a(Ljava/lang/Float;)V

    :cond_4
    return-void
.end method

.method public static b()Z
    .locals 3

    .line 46
    :try_start_0
    sget-object v0, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->y()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eqz v0, :cond_0

    .line 47
    sget-object v0, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 49
    :cond_0
    sget-object v0, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 50
    :cond_1
    sget-boolean v0, Lcom/inmobi/media/k80;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    :goto_0
    return v1

    :cond_2
    const/4 v0, 0x0

    return v0

    .line 51
    :catchall_0
    sget-boolean v0, Lcom/inmobi/media/k80;->h:Z

    return v0
.end method


# virtual methods
.method public final declared-synchronized a()F
    .locals 6

    monitor-enter p0

    const/4 v0, 0x0

    .line 64
    :try_start_0
    invoke-static {}, Lcom/inmobi/media/x;->b()Z

    move-result v1

    .line 65
    sget-object v2, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v4

    .line 66
    :goto_0
    sget-object v5, Lcom/inmobi/media/x;->b:Landroid/media/AudioManager;

    if-eqz v5, :cond_1

    invoke-virtual {v5, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-eqz v1, :cond_2

    monitor-exit p0

    return v0

    :cond_2
    if-gez v2, :cond_3

    monitor-exit p0

    return v0

    :cond_3
    if-le v2, v4, :cond_4

    monitor-exit p0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    :cond_4
    if-nez v4, :cond_5

    monitor-exit p0

    return v0

    :cond_5
    int-to-float v0, v2

    int-to-float v1, v4

    div-float/2addr v0, v1

    monitor-exit p0

    return v0

    :catchall_0
    monitor-exit p0

    return v0
.end method

.method public final b(Landroid/content/Context;)V
    .locals 2

    .line 36
    sget-object v0, Lcom/inmobi/media/x;->c:Lcom/inmobi/media/s;

    if-eqz v0, :cond_0

    .line 37
    new-instance v1, Lcom/inmobi/media/x$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, v0}, Lcom/inmobi/media/x$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;Lcom/inmobi/media/s;)V

    invoke-static {v1}, Lcom/inmobi/media/da;->a(Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 39
    :cond_0
    new-instance v0, Lcom/inmobi/media/s;

    invoke-direct {v0}, Lcom/inmobi/media/s;-><init>()V

    sput-object v0, Lcom/inmobi/media/x;->c:Lcom/inmobi/media/s;

    .line 40
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 41
    sget-object v1, Lcom/inmobi/media/x;->c:Lcom/inmobi/media/s;

    invoke-static {p1, v1, v0}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 43
    invoke-virtual {p0}, Lcom/inmobi/media/x;->a()F

    move-result p1

    .line 44
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Lcom/inmobi/media/x;->a(Ljava/lang/Float;)V

    return-void
.end method
