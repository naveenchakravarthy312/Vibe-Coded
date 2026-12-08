.class public final Lcom/moloco/sdk/internal/error/crash/anr/d;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/anr/d$b;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppExitInfoAnrReporter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppExitInfoAnrReporter.kt\ncom/moloco/sdk/internal/error/crash/anr/AppExitInfoAnrReporter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,282:1\n774#2:283\n865#2,2:284\n774#2:286\n865#2,2:287\n774#2:289\n865#2,2:290\n1056#2:292\n2746#2,3:294\n774#2:297\n865#2,2:298\n1563#2:300\n1634#2,3:301\n1563#2:304\n1634#2,3:305\n1#3:293\n*S KotlinDebug\n*F\n+ 1 AppExitInfoAnrReporter.kt\ncom/moloco/sdk/internal/error/crash/anr/AppExitInfoAnrReporter\n*L\n86#1:283\n86#1:284,2\n87#1:286\n87#1:287,2\n90#1:289\n90#1:290,2\n91#1:292\n142#1:294,3\n171#1:297\n171#1:298,2\n173#1:300\n173#1:301,3\n237#1:304\n237#1:305,3\n*E\n"
.end annotation


# static fields
.field public static final i:Lcom/moloco/sdk/internal/error/crash/anr/d$b;

.field public static final j:I

.field public static final k:Ljava/lang/String; = "AppExitInfoAnrReporter"

.field public static final l:I = 0x6

.field public static final m:I = 0x64

.field public static final n:I = 0x10

.field public static final o:J = 0x1cf7c5800L

.field public static final p:I = 0x5

.field public static final q:I = 0x28

.field public static final r:I = 0x10

.field public static final s:Ljava/lang/String; = "ApplicationNotResponding"

.field public static final t:Ljava/lang/String; = "Application Not Responding"

.field public static final u:Ljava/lang/String; = "crashWindowBegin"

.field public static final v:Ljava/lang/String; = "crashWindowEnd"

.field public static final w:Ljava/lang/String; = "anrForeground"


# instance fields
.field public final a:Lcom/moloco/sdk/internal/error/crash/anr/e;

.field public final b:Lcom/moloco/sdk/internal/error/crash/anr/c;

.field public final c:Lcom/moloco/sdk/internal/error/crash/anr/b;

.field public final d:Lcom/moloco/sdk/internal/error/crash/data/a;

.field public final e:Lcom/moloco/sdk/internal/error/crash/i;

.field public final f:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;"
        }
    .end annotation
.end field

.field public volatile h:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/anr/d$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/anr/d$b;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/anr/d;->i:Lcom/moloco/sdk/internal/error/crash/anr/d$b;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/anr/d;->j:I

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/anr/e;Lcom/moloco/sdk/internal/error/crash/anr/c;Lcom/moloco/sdk/internal/error/crash/anr/b;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/anr/e;",
            "Lcom/moloco/sdk/internal/error/crash/anr/c;",
            "Lcom/moloco/sdk/internal/error/crash/anr/b;",
            "Lcom/moloco/sdk/internal/error/crash/data/a;",
            "Lcom/moloco/sdk/internal/error/crash/i;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;)V"
        }
    .end annotation

    const-string v0, "exitInfoSource"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "watermarkStore"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "traceParser"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "repository"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metrics"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nowMillis"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tunables"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->a:Lcom/moloco/sdk/internal/error/crash/anr/e;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->b:Lcom/moloco/sdk/internal/error/crash/anr/c;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->c:Lcom/moloco/sdk/internal/error/crash/anr/b;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    .line 6
    iput-object p5, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->e:Lcom/moloco/sdk/internal/error/crash/i;

    .line 7
    iput-object p6, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->f:Lkotlin/jvm/functions/Function0;

    .line 9
    iput-object p7, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->g:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/anr/e;Lcom/moloco/sdk/internal/error/crash/anr/c;Lcom/moloco/sdk/internal/error/crash/anr/b;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 8

    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_0

    .line 10
    sget-object p6, Lcom/moloco/sdk/internal/error/crash/anr/d$a;->a:Lcom/moloco/sdk/internal/error/crash/anr/d$a;

    :cond_0
    move-object v6, p6

    and-int/lit8 p6, p8, 0x40

    if-eqz p6, :cond_1

    .line 12
    new-instance p6, Lcom/moloco/sdk/internal/error/crash/anr/d$$ExternalSyntheticLambda1;

    invoke-direct {p6}, Lcom/moloco/sdk/internal/error/crash/anr/d$$ExternalSyntheticLambda1;-><init>()V

    move-object v7, p6

    goto :goto_0

    :cond_1
    move-object v7, p7

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 13
    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/error/crash/anr/d;-><init>(Lcom/moloco/sdk/internal/error/crash/anr/e;Lcom/moloco/sdk/internal/error/crash/anr/c;Lcom/moloco/sdk/internal/error/crash/anr/b;Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/i;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/error/crash/anr/d;Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 2
    new-instance p3, Lcom/moloco/sdk/internal/error/crash/anr/d$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/moloco/sdk/internal/error/crash/anr/d$$ExternalSyntheticLambda0;-><init>()V

    .line 3
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/anr/d;->a(Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)I

    move-result p0

    return p0
.end method

.method public static final a()Lcom/moloco/sdk/internal/error/crash/m;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m$a;->a()Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object v0

    return-object v0
.end method

.method public static final a(JLjava/lang/String;)Lkotlin/Unit;
    .locals 0

    const-string p0, "<unused var>"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)I
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/model/c;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)I"
        }
    .end annotation

    const-string v0, "metadata"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportingUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onPersisted"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/anr/d;->b(Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 7
    sget-object v0, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const-string v1, "AppExitInfoAnrReporter"

    const-string v2, "ANR scan failed"

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 8
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->h:Ljava/lang/String;

    .line 9
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->e:Lcom/moloco/sdk/internal/error/crash/i;

    const-string p2, "anr_reporter"

    invoke-virtual {p1, p2}, Lcom/moloco/sdk/internal/error/crash/i;->a(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/anr/e$a;Lcom/moloco/sdk/internal/error/crash/model/c;)Lcom/moloco/sdk/internal/error/crash/model/d;
    .locals 29

    move-object/from16 v1, p0

    .line 10
    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->e()Ljava/io/InputStream;

    move-result-object v2

    const/4 v0, 0x0

    if-eqz v2, :cond_f

    .line 166
    :try_start_0
    new-instance v3, Ljava/lang/String;

    .line 167
    invoke-static {v2}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v4

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 168
    iget-object v2, v1, Lcom/moloco/sdk/internal/error/crash/anr/d;->c:Lcom/moloco/sdk/internal/error/crash/anr/b;

    invoke-virtual {v2, v3}, Lcom/moloco/sdk/internal/error/crash/anr/b;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 169
    iget-object v3, v1, Lcom/moloco/sdk/internal/error/crash/anr/d;->c:Lcom/moloco/sdk/internal/error/crash/anr/b;

    invoke-virtual {v3, v2}, Lcom/moloco/sdk/internal/error/crash/anr/b;->a(Ljava/util/List;)Lcom/moloco/sdk/internal/error/crash/anr/b$b;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v0

    .line 172
    :cond_0
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->a()Ljava/util/List;

    move-result-object v4

    .line 324
    instance-of v5, v4, Ljava/util/Collection;

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_7

    .line 325
    :cond_1
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/moloco/sdk/internal/error/crash/anr/b$a;

    .line 326
    sget-object v6, Lcom/moloco/sdk/internal/error/crash/o;->a:Lcom/moloco/sdk/internal/error/crash/o;

    invoke-virtual {v5}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/moloco/sdk/internal/error/crash/o;->b(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 328
    sget-object v4, Lcom/moloco/sdk/internal/error/crash/model/n;->a:Lcom/moloco/sdk/internal/error/crash/model/n;

    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/moloco/sdk/internal/error/crash/model/n;->a(J)Ljava/lang/String;

    move-result-object v5

    .line 330
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v7

    .line 331
    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v8

    const/16 v4, 0x3e8

    int-to-long v10, v4

    div-long/2addr v8, v10

    .line 332
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->S()Ljava/lang/String;

    move-result-object v13

    .line 333
    new-instance v14, Lcom/moloco/sdk/internal/error/crash/model/m;

    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->S()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    invoke-direct {v14, v0, v4, v6, v0}, Lcom/moloco/sdk/internal/error/crash/model/m;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 334
    new-instance v4, Lcom/moloco/sdk/internal/error/crash/model/i;

    .line 336
    new-instance v15, Lcom/moloco/sdk/internal/error/crash/model/o;

    .line 338
    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->a()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_3

    const-string v10, "Application Not Responding"

    :cond_3
    move-object/from16 v18, v10

    .line 339
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->d()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    .line 340
    new-instance v10, Lcom/moloco/sdk/internal/error/crash/model/p;

    .line 341
    const-string v11, "AppExitInfo"

    const/4 v12, 0x0

    invoke-direct {v10, v11, v12}, Lcom/moloco/sdk/internal/error/crash/model/p;-><init>(Ljava/lang/String;Z)V

    .line 345
    invoke-virtual {v1, v3}, Lcom/moloco/sdk/internal/error/crash/anr/d;->a(Lcom/moloco/sdk/internal/error/crash/anr/b$b;)Lcom/moloco/sdk/internal/error/crash/model/r;

    move-result-object v21

    const/16 v22, 0x2

    const/16 v23, 0x0

    .line 346
    const-string v16, "ApplicationNotResponding"

    const/16 v17, 0x0

    move-object/from16 v20, v10

    invoke-direct/range {v15 .. v23}, Lcom/moloco/sdk/internal/error/crash/model/o;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Lcom/moloco/sdk/internal/error/crash/model/p;Lcom/moloco/sdk/internal/error/crash/model/r;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 347
    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 348
    invoke-direct {v4, v10}, Lcom/moloco/sdk/internal/error/crash/model/i;-><init>(Ljava/util/List;)V

    .line 369
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 495
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 496
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move/from16 v16, v12

    move-object v12, v15

    check-cast v12, Lcom/moloco/sdk/internal/error/crash/anr/b$b;

    if-eq v12, v3, :cond_4

    .line 497
    invoke-virtual {v12}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->a()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4

    .line 624
    invoke-interface {v11, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_4
    move/from16 v12, v16

    goto :goto_0

    :cond_5
    move/from16 v16, v12

    .line 625
    invoke-static {v10, v11}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 626
    iget-object v10, v1, Lcom/moloco/sdk/internal/error/crash/anr/d;->g:Lkotlin/jvm/functions/Function0;

    invoke-interface {v10}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v10}, Lcom/moloco/sdk/internal/error/crash/m;->n()I

    move-result v10

    invoke-static {v2, v10}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    .line 754
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v2, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 755
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 756
    check-cast v11, Lcom/moloco/sdk/internal/error/crash/anr/b$b;

    .line 757
    new-instance v17, Lcom/moloco/sdk/internal/error/crash/model/s;

    .line 758
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->d()J

    move-result-wide v18

    if-ne v11, v3, :cond_6

    move/from16 v20, v6

    goto :goto_2

    :cond_6
    move/from16 v20, v16

    .line 760
    :goto_2
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->b()Ljava/lang/String;

    move-result-object v21

    .line 761
    invoke-virtual {v1, v11}, Lcom/moloco/sdk/internal/error/crash/anr/d;->a(Lcom/moloco/sdk/internal/error/crash/anr/b$b;)Lcom/moloco/sdk/internal/error/crash/model/r;

    move-result-object v22

    .line 762
    invoke-direct/range {v17 .. v22}, Lcom/moloco/sdk/internal/error/crash/model/s;-><init>(JZLjava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/r;)V

    move-object/from16 v11, v17

    .line 890
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 891
    :cond_7
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/model/u;

    invoke-direct {v2, v10}, Lcom/moloco/sdk/internal/error/crash/model/u;-><init>(Ljava/util/List;)V

    .line 909
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->N()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_3

    :cond_8
    move-object v3, v0

    :goto_3
    if-eqz v3, :cond_9

    .line 910
    new-instance v10, Lcom/moloco/sdk/internal/error/crash/model/g;

    new-instance v11, Lcom/moloco/sdk/internal/error/crash/model/f;

    invoke-direct {v11, v0, v3, v6, v0}, Lcom/moloco/sdk/internal/error/crash/model/f;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v10, v3}, Lcom/moloco/sdk/internal/error/crash/model/g;-><init>(Ljava/util/List;)V

    move-object/from16 v18, v10

    goto :goto_4

    :cond_9
    move-object/from16 v18, v0

    .line 912
    :goto_4
    new-instance v19, Lcom/moloco/sdk/internal/error/crash/model/b;

    .line 913
    new-instance v20, Lcom/moloco/sdk/internal/error/crash/model/a;

    .line 914
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->y()Ljava/lang/String;

    move-result-object v21

    .line 915
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->z()Ljava/lang/String;

    move-result-object v22

    .line 916
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v23

    .line 917
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->B()Ljava/lang/String;

    move-result-object v24

    .line 918
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->C()Ljava/lang/String;

    move-result-object v25

    .line 919
    invoke-direct/range {v20 .. v25}, Lcom/moloco/sdk/internal/error/crash/model/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    new-instance v21, Lcom/moloco/sdk/internal/error/crash/model/h;

    .line 927
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->G()Ljava/lang/String;

    move-result-object v22

    .line 928
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->F()Ljava/lang/String;

    move-result-object v23

    .line 929
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->D()Ljava/lang/String;

    move-result-object v24

    .line 930
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->E()Ljava/lang/String;

    move-result-object v25

    .line 931
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->Q()Ljava/lang/Integer;

    move-result-object v26

    .line 932
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->R()Ljava/lang/Integer;

    move-result-object v27

    .line 933
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->T()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v28

    .line 934
    invoke-direct/range {v21 .. v28}, Lcom/moloco/sdk/internal/error/crash/model/h;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V

    .line 943
    new-instance v22, Lcom/moloco/sdk/internal/error/crash/model/j;

    .line 944
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->L()Ljava/lang/String;

    move-result-object v24

    .line 945
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->K()Ljava/lang/String;

    move-result-object v25

    .line 946
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->x()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v27, 0x1

    const/16 v28, 0x0

    const/16 v23, 0x0

    .line 947
    invoke-direct/range {v22 .. v28}, Lcom/moloco/sdk/internal/error/crash/model/j;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 952
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/model/l;

    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->P()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v3, v0, v10, v6, v0}, Lcom/moloco/sdk/internal/error/crash/model/l;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 953
    new-instance v10, Lcom/moloco/sdk/internal/error/crash/model/v;

    .line 954
    sget-object v11, Lcom/moloco/sdk/internal/error/crash/model/n;->a:Lcom/moloco/sdk/internal/error/crash/model/n;

    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v12

    .line 955
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v11

    const/16 v15, 0x10

    invoke-static {v11, v15}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    .line 956
    invoke-direct {v10, v12, v11}, Lcom/moloco/sdk/internal/error/crash/model/v;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v23, v3

    move-object/from16 v24, v10

    .line 957
    invoke-direct/range {v19 .. v24}, Lcom/moloco/sdk/internal/error/crash/model/b;-><init>(Lcom/moloco/sdk/internal/error/crash/model/a;Lcom/moloco/sdk/internal/error/crash/model/h;Lcom/moloco/sdk/internal/error/crash/model/j;Lcom/moloco/sdk/internal/error/crash/model/l;Lcom/moloco/sdk/internal/error/crash/model/v;)V

    .line 986
    const-string v3, "platform"

    const-string v10, "android"

    invoke-static {v3, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 987
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Android "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->L()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "OS"

    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 988
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->z()Ljava/lang/String;

    move-result-object v11

    const-string v12, "App"

    invoke-static {v12, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 989
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v12

    const-string v15, "AppVersion"

    invoke-static {v15, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .line 990
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->y()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v0

    const-string v0, "BundleID"

    invoke-static {v0, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 991
    const-string v15, "appVersionMismatch"

    move/from16 v20, v6

    const-string v6, "false"

    invoke-static {v15, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v15, 0x6

    new-array v15, v15, [Lkotlin/Pair;

    aput-object v3, v15, v16

    aput-object v10, v15, v20

    const/4 v3, 0x2

    aput-object v11, v15, v3

    const/4 v3, 0x3

    aput-object v12, v15, v3

    const/4 v3, 0x4

    aput-object v0, v15, v3

    const/4 v0, 0x5

    aput-object v6, v15, v0

    .line 992
    invoke-static {v15}, Lkotlin/collections/MapsKt;->linkedMapOf([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 1000
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v3

    .line 1001
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->H()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    const-string v10, "idfa"

    invoke-interface {v3, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1002
    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->I()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_c

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b

    goto :goto_5

    :cond_b
    move-object/from16 v6, v17

    :goto_5
    if-eqz v6, :cond_c

    const-string v10, "idfv"

    invoke-interface {v3, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1003
    :cond_c
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->O()Ljava/lang/String;

    move-result-object v6

    const-string v10, "regionFormat"

    invoke-interface {v3, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1004
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->J()Ljava/lang/String;

    move-result-object v6

    const-string v10, "lowPowerModeEnabled"

    invoke-interface {v3, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1005
    invoke-virtual/range {p2 .. p2}, Lcom/moloco/sdk/internal/error/crash/model/c;->M()Ljava/lang/String;

    move-result-object v6

    const-string v10, "pid"

    invoke-interface {v3, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    const-string v6, "crashWindowBegin"

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    const-string v6, "crashWindowEnd"

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1009
    invoke-virtual/range {p1 .. p1}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->b()I

    move-result v5

    const/16 v6, 0x64

    if-gt v5, v6, :cond_d

    move/from16 v6, v20

    goto :goto_6

    :cond_d
    move/from16 v6, v16

    :goto_6
    invoke-static {v6}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v5

    const-string v6, "anrForeground"

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1011
    invoke-static {v3}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v21

    .line 1012
    new-instance v6, Lcom/moloco/sdk/internal/error/crash/model/d;

    const/16 v22, 0x9c

    const/16 v23, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    move-object/from16 v20, v0

    move-object/from16 v17, v2

    move-object/from16 v16, v4

    invoke-direct/range {v6 .. v23}, Lcom/moloco/sdk/internal/error/crash/model/d;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/m;Lcom/moloco/sdk/internal/error/crash/model/t;Lcom/moloco/sdk/internal/error/crash/model/i;Lcom/moloco/sdk/internal/error/crash/model/u;Lcom/moloco/sdk/internal/error/crash/model/g;Lcom/moloco/sdk/internal/error/crash/model/b;Ljava/util/Map;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6

    :cond_e
    :goto_7
    move-object/from16 v17, v0

    return-object v17

    :catchall_0
    move-exception v0

    move-object v3, v0

    .line 1013
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_f
    move-object/from16 v17, v0

    return-object v17
.end method

.method public final a(Lcom/moloco/sdk/internal/error/crash/anr/b$b;)Lcom/moloco/sdk/internal/error/crash/model/r;
    .locals 11

    .line 1014
    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/anr/b$b;->a()Ljava/util/List;

    move-result-object p1

    .line 1081
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1082
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1083
    check-cast v1, Lcom/moloco/sdk/internal/error/crash/anr/b$a;

    .line 1084
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/model/q;

    .line 1085
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->d()Ljava/lang/String;

    move-result-object v3

    .line 1086
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->a()Ljava/lang/String;

    move-result-object v4

    .line 1087
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->b()Ljava/lang/String;

    move-result-object v5

    .line 1088
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->c()Ljava/lang/Integer;

    move-result-object v6

    .line 1089
    sget-object v7, Lcom/moloco/sdk/internal/error/crash/o;->a:Lcom/moloco/sdk/internal/error/crash/o;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/anr/b$a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/moloco/sdk/internal/error/crash/o;->b(Ljava/lang/String;)Z

    move-result v8

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v7, 0x0

    .line 1090
    invoke-direct/range {v2 .. v10}, Lcom/moloco/sdk/internal/error/crash/model/q;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1158
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1159
    :cond_0
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asReversed(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 1160
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->g:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->l()I

    move-result v0

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    .line 1161
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/r;

    invoke-direct {v0, p1}, Lcom/moloco/sdk/internal/error/crash/model/r;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public final b(Lcom/moloco/sdk/internal/error/crash/model/c;Ljava/lang/String;Lkotlin/jvm/functions/Function2;)I
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/error/crash/model/c;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)I"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->f:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    .line 3
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->b:Lcom/moloco/sdk/internal/error/crash/anr/c;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/error/crash/anr/c;->a()J

    move-result-wide v0

    .line 4
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->a:Lcom/moloco/sdk/internal/error/crash/anr/e;

    const/16 v3, 0x10

    invoke-interface {v2, v3}, Lcom/moloco/sdk/internal/error/crash/anr/e;->a(I)Ljava/util/List;

    move-result-object v2

    .line 202
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 203
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/anr/e$a;

    .line 204
    invoke-virtual {v7}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->c()I

    move-result v7

    const/4 v8, 0x6

    if-ne v7, v8, :cond_0

    .line 402
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 404
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 405
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/anr/e$a;

    .line 406
    invoke-virtual {v7}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v7

    cmp-long v7, v7, v0

    if-lez v7, :cond_2

    .line 606
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 608
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 609
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/anr/e$a;

    .line 610
    invoke-virtual {v7}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v7

    const-wide v9, 0x1cf7c5800L

    sub-long v9, v5, v9

    cmp-long v7, v7, v9

    if-lez v7, :cond_4

    .line 810
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 812
    :cond_5
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/anr/d$c;

    invoke-direct {v2}, Lcom/moloco/sdk/internal/error/crash/anr/d$c;-><init>()V

    invoke-static {v3, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v7

    .line 813
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    .line 814
    const-string p1, "found=0 persisted=0"

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->h:Ljava/lang/String;

    return v3

    .line 822
    :cond_6
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-wide v9, v0

    move v0, v3

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/moloco/sdk/internal/error/crash/anr/e$a;

    .line 823
    invoke-virtual {p0, v11, p1}, Lcom/moloco/sdk/internal/error/crash/anr/d;->a(Lcom/moloco/sdk/internal/error/crash/anr/e$a;Lcom/moloco/sdk/internal/error/crash/model/c;)Lcom/moloco/sdk/internal/error/crash/model/d;

    move-result-object v2

    if-nez v2, :cond_7

    .line 826
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v9

    goto :goto_3

    .line 829
    :cond_7
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->e:Lcom/moloco/sdk/internal/error/crash/i;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/i;->a()V

    .line 830
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->g:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/m;->i()I

    move-result v1

    if-lt v0, v1, :cond_8

    .line 833
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v9

    goto :goto_3

    .line 836
    :cond_8
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->d:Lcom/moloco/sdk/internal/error/crash/data/a;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v3

    move-object v4, p2

    invoke-interface/range {v1 .. v6}, Lcom/moloco/sdk/internal/error/crash/data/a;->a(Lcom/moloco/sdk/internal/error/crash/model/d;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p2

    if-nez p2, :cond_9

    goto :goto_4

    .line 842
    :cond_9
    invoke-virtual {v2}, Lcom/moloco/sdk/internal/error/crash/model/d;->h()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, p2, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    .line 844
    invoke-virtual {v11}, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d()J

    move-result-wide v9

    move-object p2, v4

    goto :goto_3

    .line 846
    :cond_a
    :goto_4
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->b:Lcom/moloco/sdk/internal/error/crash/anr/c;

    invoke-interface {p1, v9, v10}, Lcom/moloco/sdk/internal/error/crash/anr/c;->a(J)V

    .line 847
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "found="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " persisted="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->h:Ljava/lang/String;

    return v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/d;->h:Ljava/lang/String;

    return-object v0
.end method
