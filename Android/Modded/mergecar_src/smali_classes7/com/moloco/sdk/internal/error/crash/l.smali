.class public final Lcom/moloco/sdk/internal/error/crash/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/k;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/l$b;,
        Lcom/moloco/sdk/internal/error/crash/l$c;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportingService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportingService.kt\ncom/moloco/sdk/internal/error/crash/CrashReportingServiceImpl\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,319:1\n12637#2,2:320\n*S KotlinDebug\n*F\n+ 1 CrashReportingService.kt\ncom/moloco/sdk/internal/error/crash/CrashReportingServiceImpl\n*L\n239#1:320,2\n*E\n"
.end annotation


# static fields
.field public static final s:Lcom/moloco/sdk/internal/error/crash/l$b;

.field public static final t:I

.field public static final u:Ljava/lang/String; = "CrashReportingService"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final v:I = 0x14
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final w:Ljava/lang/String; = "debug"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final x:Ljava/lang/String; = "release"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/moloco/sdk/internal/error/crash/e;

.field public final c:Lcom/moloco/sdk/internal/error/crash/data/a;

.field public final d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

.field public final e:Lcom/moloco/sdk/internal/error/crash/delivery/f;

.field public final f:Lcom/moloco/sdk/internal/services/config/a;

.field public final g:Lcom/moloco/sdk/internal/services/k;

.field public final h:Lcom/moloco/sdk/internal/services/y;

.field public final i:Lcom/moloco/sdk/internal/services/F;

.field public final j:Lcom/moloco/sdk/internal/services/d;

.field public final k:Lcom/moloco/sdk/internal/error/crash/i;

.field public final l:Lkotlin/coroutines/CoroutineContext;

.field public final m:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ljava/lang/String;

.field public final o:Lcom/moloco/sdk/internal/error/crash/anr/d;

.field public final p:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final q:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public volatile r:Lcom/moloco/sdk/internal/error/crash/l$c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/l$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/l$b;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/l;->s:Lcom/moloco/sdk/internal/error/crash/l$b;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/l;->t:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/error/crash/e;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/delivery/a;Lcom/moloco/sdk/internal/error/crash/delivery/f;Lcom/moloco/sdk/internal/services/config/a;Lcom/moloco/sdk/internal/services/k;Lcom/moloco/sdk/internal/services/y;Lcom/moloco/sdk/internal/services/F;Lcom/moloco/sdk/internal/services/d;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/anr/d;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/internal/error/crash/e;",
            "Lcom/moloco/sdk/internal/error/crash/data/a;",
            "Lcom/moloco/sdk/internal/error/crash/delivery/a;",
            "Lcom/moloco/sdk/internal/error/crash/delivery/f;",
            "Lcom/moloco/sdk/internal/services/config/a;",
            "Lcom/moloco/sdk/internal/services/k;",
            "Lcom/moloco/sdk/internal/services/y;",
            "Lcom/moloco/sdk/internal/services/F;",
            "Lcom/moloco/sdk/internal/services/d;",
            "Lcom/moloco/sdk/internal/error/crash/i;",
            "Lkotlin/coroutines/CoroutineContext;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/moloco/sdk/internal/error/crash/anr/d;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    const-string v15, "context"

    invoke-static {v1, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "builder"

    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "repository"

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "delivery"

    invoke-static {v4, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "sendPendingUseCase"

    invoke-static {v5, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "configService"

    invoke-static {v6, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "appInfoService"

    invoke-static {v7, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "deviceInfoService"

    invoke-static {v8, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "screenInfoService"

    invoke-static {v9, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "adDataService"

    invoke-static {v10, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "metrics"

    invoke-static {v11, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "ioDispatcher"

    invoke-static {v12, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "nowMillis"

    invoke-static {v13, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "proguardUuid"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object v1, v0, Lcom/moloco/sdk/internal/error/crash/l;->a:Landroid/content/Context;

    .line 3
    iput-object v2, v0, Lcom/moloco/sdk/internal/error/crash/l;->b:Lcom/moloco/sdk/internal/error/crash/e;

    .line 4
    iput-object v3, v0, Lcom/moloco/sdk/internal/error/crash/l;->c:Lcom/moloco/sdk/internal/error/crash/data/a;

    .line 5
    iput-object v4, v0, Lcom/moloco/sdk/internal/error/crash/l;->d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

    .line 6
    iput-object v5, v0, Lcom/moloco/sdk/internal/error/crash/l;->e:Lcom/moloco/sdk/internal/error/crash/delivery/f;

    .line 7
    iput-object v6, v0, Lcom/moloco/sdk/internal/error/crash/l;->f:Lcom/moloco/sdk/internal/services/config/a;

    .line 8
    iput-object v7, v0, Lcom/moloco/sdk/internal/error/crash/l;->g:Lcom/moloco/sdk/internal/services/k;

    .line 9
    iput-object v8, v0, Lcom/moloco/sdk/internal/error/crash/l;->h:Lcom/moloco/sdk/internal/services/y;

    .line 10
    iput-object v9, v0, Lcom/moloco/sdk/internal/error/crash/l;->i:Lcom/moloco/sdk/internal/services/F;

    .line 11
    iput-object v10, v0, Lcom/moloco/sdk/internal/error/crash/l;->j:Lcom/moloco/sdk/internal/services/d;

    .line 12
    iput-object v11, v0, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    .line 17
    iput-object v12, v0, Lcom/moloco/sdk/internal/error/crash/l;->l:Lkotlin/coroutines/CoroutineContext;

    .line 18
    iput-object v13, v0, Lcom/moloco/sdk/internal/error/crash/l;->m:Lkotlin/jvm/functions/Function0;

    .line 19
    iput-object v14, v0, Lcom/moloco/sdk/internal/error/crash/l;->n:Ljava/lang/String;

    move-object/from16 v1, p15

    .line 21
    iput-object v1, v0, Lcom/moloco/sdk/internal/error/crash/l;->o:Lcom/moloco/sdk/internal/error/crash/anr/d;

    .line 24
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, v0, Lcom/moloco/sdk/internal/error/crash/l;->p:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 25
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, v0, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/moloco/sdk/internal/error/crash/e;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/delivery/a;Lcom/moloco/sdk/internal/error/crash/delivery/f;Lcom/moloco/sdk/internal/services/config/a;Lcom/moloco/sdk/internal/services/k;Lcom/moloco/sdk/internal/services/y;Lcom/moloco/sdk/internal/services/F;Lcom/moloco/sdk/internal/services/d;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/anr/d;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    move/from16 v0, p16

    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_0

    .line 26
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getIo()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    move-object v14, v1

    goto :goto_0

    :cond_0
    move-object/from16 v14, p12

    :goto_0
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_1

    .line 27
    sget-object v1, Lcom/moloco/sdk/internal/error/crash/l$a;->a:Lcom/moloco/sdk/internal/error/crash/l$a;

    move-object v15, v1

    goto :goto_1

    :cond_1
    move-object/from16 v15, p13

    :goto_1
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_2

    .line 28
    const-string v1, ""

    move-object/from16 v16, v1

    goto :goto_2

    :cond_2
    move-object/from16 v16, p14

    :goto_2
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    move-object/from16 v17, v0

    goto :goto_3

    :cond_3
    move-object/from16 v17, p15

    :goto_3
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    .line 29
    invoke-direct/range {v2 .. v17}, Lcom/moloco/sdk/internal/error/crash/l;-><init>(Landroid/content/Context;Lcom/moloco/sdk/internal/error/crash/e;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/delivery/a;Lcom/moloco/sdk/internal/error/crash/delivery/f;Lcom/moloco/sdk/internal/services/config/a;Lcom/moloco/sdk/internal/services/k;Lcom/moloco/sdk/internal/services/y;Lcom/moloco/sdk/internal/services/F;Lcom/moloco/sdk/internal/services/d;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function0;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/anr/d;)V

    return-void
.end method

.method public static final a(Lcom/moloco/sdk/internal/error/crash/l;Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/delivery/f;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/l;->e:Lcom/moloco/sdk/internal/error/crash/delivery/f;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/l;)Lcom/moloco/sdk/internal/services/d;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/l;->j:Lcom/moloco/sdk/internal/services/d;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/l;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/error/crash/l;JLjava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "eventId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l;->f:Lcom/moloco/sdk/internal/services/config/a;

    invoke-static {v0}, Lcom/moloco/sdk/internal/error/crash/h;->c(Lcom/moloco/sdk/internal/services/config/a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 232
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/l;->d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

    invoke-interface {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/delivery/a;->a(JLjava/lang/String;)V

    .line 234
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/error/crash/l;Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/delivery/a;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/l;->d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/moloco/sdk/internal/configs/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/configs/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const-string v2, "Crash reporting enabled \u2014 endpoint="

    instance-of v3, v0, Lcom/moloco/sdk/internal/error/crash/l$d;

    if-eqz v3, :cond_0

    move-object v3, v0

    check-cast v3, Lcom/moloco/sdk/internal/error/crash/l$d;

    iget v4, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->e:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->e:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/l$d;

    invoke-direct {v3, v1, v0}, Lcom/moloco/sdk/internal/error/crash/l$d;-><init>(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 3
    iget v5, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->e:I

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v5, :cond_3

    if-eq v5, v9, :cond_2

    if-ne v5, v7, :cond_1

    iget-object v2, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->a:Ljava/lang/Object;

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/l;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    move-object v12, v0

    goto/16 :goto_3

    .line 4
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v5, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->b:Ljava/lang/Object;

    check-cast v5, Lcom/moloco/sdk/internal/configs/a;

    iget-object v10, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->a:Ljava/lang/Object;

    check-cast v10, Lcom/moloco/sdk/internal/error/crash/l;

    :try_start_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v12, v0

    move-object v2, v10

    goto/16 :goto_3

    .line 5
    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 6
    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/configs/a;->f()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/configs/a;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_5

    .line 8
    :cond_4
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->p:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 12
    :cond_5
    :try_start_2
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->l:Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/moloco/sdk/internal/error/crash/l$e;

    invoke-direct {v5, v1, v6}, Lcom/moloco/sdk/internal/error/crash/l$e;-><init>(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)V

    iput-object v1, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->a:Ljava/lang/Object;

    move-object/from16 v10, p1

    iput-object v10, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->b:Ljava/lang/Object;

    iput v9, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->e:I

    invoke-static {v0, v5, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-ne v0, v4, :cond_6

    goto :goto_2

    :cond_6
    move-object v5, v10

    move-object v10, v1

    .line 13
    :goto_1
    :try_start_3
    check-cast v0, Ljava/lang/String;

    .line 23
    invoke-virtual {v10, v0}, Lcom/moloco/sdk/internal/error/crash/l;->b(Ljava/lang/String;)Lcom/moloco/sdk/internal/error/crash/model/c;

    move-result-object v0

    .line 25
    sget-object v11, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->a:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;

    iget-object v12, v10, Lcom/moloco/sdk/internal/error/crash/l;->a:Landroid/content/Context;

    invoke-virtual {v11, v12}, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;->a(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;

    .line 27
    sget-object v11, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    new-instance v12, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda0;

    invoke-direct {v12, v10}, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/error/crash/l;)V

    invoke-virtual {v11, v12}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b(Lkotlin/jvm/functions/Function1;)V

    .line 28
    new-instance v12, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda1;

    invoke-direct {v12, v10}, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda1;-><init>(Lcom/moloco/sdk/internal/error/crash/l;)V

    invoke-virtual {v11, v12}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a(Lkotlin/jvm/functions/Function1;)V

    .line 29
    new-instance v11, Lcom/moloco/sdk/internal/error/crash/l$c;

    .line 30
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/configs/a;->i()Ljava/lang/String;

    move-result-object v12

    .line 31
    invoke-direct {v11, v12, v0}, Lcom/moloco/sdk/internal/error/crash/l$c;-><init>(Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/c;)V

    iput-object v11, v10, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    .line 35
    iget-object v0, v10, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    invoke-virtual {v0, v9}, Lcom/moloco/sdk/internal/error/crash/i;->a(Z)V

    .line 36
    sget-object v11, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v12, "CrashReportingService"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/configs/a;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0xc

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 40
    invoke-virtual {v5}, Lcom/moloco/sdk/internal/configs/a;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/moloco/sdk/internal/error/crash/l;->c(Ljava/lang/String;)V

    .line 41
    iput-object v10, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->a:Ljava/lang/Object;

    iput-object v6, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->b:Ljava/lang/Object;

    iput v7, v3, Lcom/moloco/sdk/internal/error/crash/l$d;->e:I

    invoke-virtual {v10, v3}, Lcom/moloco/sdk/internal/error/crash/l;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne v0, v4, :cond_7

    :goto_2
    return-object v4

    :catchall_2
    move-exception v0

    move-object v12, v0

    move-object v2, v1

    .line 43
    :goto_3
    iget-object v0, v2, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    invoke-virtual {v0, v8}, Lcom/moloco/sdk/internal/error/crash/i;->a(Z)V

    .line 44
    sget-object v9, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v14, 0x8

    const/4 v15, 0x0

    const-string v10, "CrashReportingService"

    const-string v11, "Crash reporting enable failed"

    const/4 v13, 0x0

    invoke-static/range {v9 .. v15}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 46
    iget-object v0, v2, Lcom/moloco/sdk/internal/error/crash/l;->p:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 48
    :cond_7
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 49
    :cond_8
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lcom/moloco/sdk/internal/error/crash/l$f;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/l$f;

    iget v1, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/l$f;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/l$f;-><init>(Lcom/moloco/sdk/internal/error/crash/l;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 235
    iget v2, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/l;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 236
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v0, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/l;

    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v3, p1

    move-object p1, v1

    goto :goto_3

    .line 237
    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 238
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l;->f:Lcom/moloco/sdk/internal/services/config/a;

    invoke-static {p1}, Lcom/moloco/sdk/internal/error/crash/h;->b(Lcom/moloco/sdk/internal/services/config/a;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 240
    :cond_4
    :try_start_2
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l;->f:Lcom/moloco/sdk/internal/services/config/a;

    invoke-static {p1}, Lcom/moloco/sdk/internal/error/crash/h;->c(Lcom/moloco/sdk/internal/services/config/a;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 242
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l;->e:Lcom/moloco/sdk/internal/error/crash/delivery/f;

    const-string v2, "app_start_scan"

    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->a:Ljava/lang/Object;

    iput v4, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    invoke-interface {p1, v2, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/f;->a(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_7

    goto :goto_1

    .line 244
    :cond_5
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l;->d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

    iput-object p0, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->a:Ljava/lang/Object;

    iput v3, v0, Lcom/moloco/sdk/internal/error/crash/l$f;->d:I

    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/a;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne p1, v1, :cond_6

    :goto_1
    return-object v1

    :cond_6
    move-object v1, p0

    .line 245
    :goto_2
    :try_start_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object p1, v0

    move-object v3, p1

    move-object p1, p0

    .line 248
    :goto_3
    sget-object v0, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "CrashReportingService"

    const-string v2, "Pending crash report scan failed"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 249
    iget-object p1, p1, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    const-string v0, "pending_scan"

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/error/crash/i;->a(Ljava/lang/String;)V

    .line 251
    :cond_7
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/l$c;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 9

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 54
    :cond_1
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/l$c;

    .line 56
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/l$c;->a()Lcom/moloco/sdk/internal/error/crash/model/c;

    move-result-object v0

    .line 57
    invoke-direct {v1, p1, v0}, Lcom/moloco/sdk/internal/error/crash/l$c;-><init>(Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/c;)V

    iput-object v1, p0, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    .line 61
    sget-object v2, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Crash reporting endpoint overridden \u2014 endpoint="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xc

    const/4 v8, 0x0

    const-string v3, "CrashReportingService"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/Throwable;)V
    .locals 20

    move-object/from16 v1, p0

    const-string v0, "Moloco crash captured \u2014 eventId="

    const-string v2, "Moloco crash captured but not persisted (eventId="

    const-string v3, "throwable"

    move-object/from16 v5, p1

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object v3, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    const/4 v10, 0x0

    invoke-virtual {v3, v10, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_0

    .line 64
    :cond_0
    :try_start_0
    iget-object v3, v1, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    if-nez v3, :cond_1

    .line 65
    sget-object v4, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v5, "CrashReportingService"

    const-string v6, "onCrash ignored \u2014 reporting not enabled"

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 111
    :cond_1
    :try_start_1
    invoke-virtual/range {p0 .. p1}, Lcom/moloco/sdk/internal/error/crash/l;->b(Ljava/lang/Throwable;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 112
    sget-object v11, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v12, "CrashReportingService"

    const-string v13, "onCrash ignored \u2014 crash originates in the crash pipeline (self-crash guard)"

    const/4 v15, 0x4

    const/16 v16, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lcom/moloco/sdk/internal/MolocoLogger;->debug$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 153
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 154
    :cond_2
    :try_start_2
    iget-object v4, v1, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/i;->b()V

    .line 156
    iget-object v4, v1, Lcom/moloco/sdk/internal/error/crash/l;->b:Lcom/moloco/sdk/internal/error/crash/e;

    .line 159
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    const-string v7, "currentThread(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/l$c;->a()Lcom/moloco/sdk/internal/error/crash/model/c;

    move-result-object v7

    .line 161
    iget-object v8, v1, Lcom/moloco/sdk/internal/error/crash/l;->m:Lkotlin/jvm/functions/Function0;

    invoke-interface {v8}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    .line 162
    invoke-interface/range {v4 .. v9}, Lcom/moloco/sdk/internal/error/crash/e;->a(Ljava/lang/Throwable;Ljava/lang/Thread;Lcom/moloco/sdk/internal/error/crash/model/c;J)Lcom/moloco/sdk/internal/error/crash/model/d;

    move-result-object v12

    .line 169
    iget-object v11, v1, Lcom/moloco/sdk/internal/error/crash/l;->c:Lcom/moloco/sdk/internal/error/crash/data/a;

    .line 171
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/l$c;->a()Lcom/moloco/sdk/internal/error/crash/model/c;

    move-result-object v4

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v13

    .line 172
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/l$c;->b()Ljava/lang/String;

    move-result-object v14

    .line 173
    iget-object v4, v1, Lcom/moloco/sdk/internal/error/crash/l;->m:Lkotlin/jvm/functions/Function0;

    invoke-interface {v4}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 174
    invoke-interface/range {v11 .. v16}, Lcom/moloco/sdk/internal/error/crash/data/a;->a(Lcom/moloco/sdk/internal/error/crash/model/d;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 184
    iget-object v2, v1, Lcom/moloco/sdk/internal/error/crash/l;->f:Lcom/moloco/sdk/internal/services/config/a;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/h;->c(Lcom/moloco/sdk/internal/services/config/a;)Z

    move-result v2

    .line 185
    sget-object v13, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    .line 186
    const-string v14, "CrashReportingService"

    .line 187
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/moloco/sdk/internal/error/crash/model/d;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", rowId="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", endpoint="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 188
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/l$c;->b()Ljava/lang/String;

    move-result-object v3

    .line 189
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 190
    const-string v3, ", wmEnqueue="

    .line 191
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    xor-int/lit8 v3, v2, 0x1

    .line 192
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 193
    invoke-static/range {v13 .. v19}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    if-nez v2, :cond_3

    .line 199
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->d:Lcom/moloco/sdk/internal/error/crash/delivery/a;

    invoke-virtual {v12}, Lcom/moloco/sdk/internal/error/crash/model/d;->h()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v4, v5, v2}, Lcom/moloco/sdk/internal/error/crash/delivery/a;->a(JLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 206
    :cond_3
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 207
    :cond_4
    :try_start_3
    sget-object v0, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v3, "CrashReportingService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/moloco/sdk/internal/error/crash/model/d;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x29

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->warn$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 225
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_0
    move-exception v0

    move-object v5, v0

    .line 226
    :try_start_4
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    const-string v2, "on_crash"

    invoke-virtual {v0, v2}, Lcom/moloco/sdk/internal/error/crash/i;->a(Ljava/lang/String;)V

    .line 227
    sget-object v2, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v3, "CrashReportingService"

    const-string v4, "Crash reporting failed"

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 229
    iget-object v0, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_0
    return-void

    :catchall_1
    move-exception v0

    .line 230
    iget-object v2, v1, Lcom/moloco/sdk/internal/error/crash/l;->q:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0
.end method

.method public final b(Ljava/lang/String;)Lcom/moloco/sdk/internal/error/crash/model/c;
    .locals 28

    move-object/from16 v0, p0

    .line 92
    iget-object v1, v0, Lcom/moloco/sdk/internal/error/crash/l;->g:Lcom/moloco/sdk/internal/services/k;

    invoke-interface {v1}, Lcom/moloco/sdk/internal/services/k;->invoke()Lcom/moloco/sdk/internal/services/j;

    move-result-object v1

    .line 93
    iget-object v2, v0, Lcom/moloco/sdk/internal/error/crash/l;->h:Lcom/moloco/sdk/internal/services/y;

    invoke-interface {v2}, Lcom/moloco/sdk/internal/services/y;->b()Lcom/moloco/sdk/internal/services/x;

    move-result-object v2

    .line 94
    iget-object v3, v0, Lcom/moloco/sdk/internal/error/crash/l;->i:Lcom/moloco/sdk/internal/services/F;

    invoke-interface {v3}, Lcom/moloco/sdk/internal/services/F;->a()Lcom/moloco/sdk/internal/services/E;

    move-result-object v3

    .line 95
    new-instance v4, Lcom/moloco/sdk/internal/error/crash/model/c;

    .line 97
    iget-object v6, v0, Lcom/moloco/sdk/internal/error/crash/l;->n:Ljava/lang/String;

    .line 98
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/j;->b()Ljava/lang/String;

    move-result-object v7

    .line 99
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/j;->a()Ljava/lang/String;

    move-result-object v8

    .line 100
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/j;->c()Ljava/lang/String;

    move-result-object v9

    .line 101
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/services/j;->d()Ljava/lang/String;

    move-result-object v10

    .line 102
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/l;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "debug"

    goto :goto_0

    :cond_0
    const-string v1, "release"

    :goto_0
    move-object v11, v1

    .line 103
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/services/x;->v()Ljava/lang/String;

    move-result-object v12

    .line 104
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/services/x;->t()Ljava/lang/String;

    move-result-object v13

    .line 105
    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->firstOrNull([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    const-string v5, ""

    if-nez v1, :cond_2

    move-object v14, v5

    goto :goto_2

    :cond_2
    move-object v14, v1

    .line 106
    :goto_2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v15

    const-string v1, "toString(...)"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/services/E;->n()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 108
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/services/E;->l()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 109
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/l;->b()Z

    move-result v18

    .line 110
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/services/x;->x()Ljava/lang/String;

    move-result-object v19

    .line 111
    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    if-nez v1, :cond_3

    move-object/from16 v20, v5

    goto :goto_3

    :cond_3
    move-object/from16 v20, v1

    .line 112
    :goto_3
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/services/x;->n()I

    move-result v21

    .line 113
    const-string v1, "java.vm.version"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 119
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getCountry(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/l;->d()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v26

    .line 123
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v27

    const/16 v24, 0x0

    .line 124
    const-string v5, "4.13.0"

    move-object/from16 v23, p1

    move-object/from16 v25, v1

    invoke-direct/range {v4 .. v27}, Lcom/moloco/sdk/internal/error/crash/model/c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v4
.end method

.method public final b()Z
    .locals 6

    .line 125
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    const-string v5, "generic"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-ne v5, v3, :cond_0

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 126
    const-string v5, "emulator"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v3, :cond_1

    goto :goto_0

    .line 127
    :cond_1
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v5, "Emulator"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-ne v5, v3, :cond_2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 128
    const-string v5, "sdk_gphone"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v3, :cond_3

    goto :goto_0

    .line 129
    :cond_3
    sget-object v0, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    if-eqz v0, :cond_4

    const-string v5, "ranchu"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-ne v5, v3, :cond_4

    goto :goto_0

    :cond_4
    if-eqz v0, :cond_5

    .line 130
    const-string v5, "goldfish"

    invoke-static {v0, v5, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v3, :cond_5

    :goto_0
    return v3

    :cond_5
    return v4
.end method

.method public final b(Ljava/lang/Throwable;)Z
    .locals 9

    .line 2
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz p1, :cond_2

    const/16 v3, 0x14

    if-ge v2, v3, :cond_2

    .line 5
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 6
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    const-string v4, "getStackTrace(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 88
    sget-object v7, Lcom/moloco/sdk/internal/error/crash/o;->a:Lcom/moloco/sdk/internal/error/crash/o;

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    const-string v8, "getClassName(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Lcom/moloco/sdk/internal/error/crash/o;->a(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 91
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public final c(Ljava/lang/String;)V
    .locals 8

    const-string v0, "Persisted "

    .line 1
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/l;->o:Lcom/moloco/sdk/internal/error/crash/anr/d;

    if-nez v1, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/l;->r:Lcom/moloco/sdk/internal/error/crash/l$c;

    if-nez v2, :cond_1

    goto :goto_0

    .line 5
    :cond_1
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/error/crash/l$c;->a()Lcom/moloco/sdk/internal/error/crash/model/c;

    move-result-object v2

    .line 6
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda2;-><init>(Lcom/moloco/sdk/internal/error/crash/l;)V

    invoke-virtual {v1, v2, p1, v3}, Lcom/moloco/sdk/internal/error/crash/anr/d;->a(Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)I

    move-result p1

    if-lez p1, :cond_2

    .line 18
    sget-object v1, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v2, "CrashReportingService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ANR report(s) from ApplicationExitInfo"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0xc

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v3, p1

    .line 21
    sget-object v0, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "CrashReportingService"

    const-string v2, "ANR scan failed"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 22
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l;->k:Lcom/moloco/sdk/internal/error/crash/i;

    const-string v0, "anr_scan"

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/error/crash/i;->a(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final c()Z
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final d()Z
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l;->a:Landroid/content/Context;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/os/PowerManager;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/os/PowerManager;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    return v1

    :catchall_0
    :cond_1
    const/4 v0, 0x0

    return v0
.end method
