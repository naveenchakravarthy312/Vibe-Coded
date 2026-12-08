.class public final Lcom/moloco/sdk/internal/error/crash/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/f$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportBuilder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportBuilder.kt\ncom/moloco/sdk/internal/error/crash/CrashReportBuilderImpl\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,206:1\n1573#2:207\n1604#2,3:208\n1607#2:212\n1#3:211\n*S KotlinDebug\n*F\n+ 1 CrashReportBuilder.kt\ncom/moloco/sdk/internal/error/crash/CrashReportBuilderImpl\n*L\n58#1:207\n58#1:208,3\n58#1:212\n*E\n"
.end annotation


# static fields
.field public static final b:Lcom/moloco/sdk/internal/error/crash/f$a;

.field public static final c:I = 0x0

.field public static final d:I = 0x14

.field public static final e:I = 0xfa

.field public static final f:I = 0x10


# instance fields
.field public final a:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/f$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/f$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/f;->b:Lcom/moloco/sdk/internal/error/crash/f$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-direct {p0, v0, v1, v0}, Lcom/moloco/sdk/internal/error/crash/f;-><init>(Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lcom/moloco/sdk/internal/error/crash/m;",
            ">;)V"
        }
    .end annotation

    const-string v0, "tunables"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/f;->a:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 8
    new-instance p1, Lcom/moloco/sdk/internal/error/crash/f$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/moloco/sdk/internal/error/crash/f$$ExternalSyntheticLambda0;-><init>()V

    .line 9
    :cond_0
    invoke-direct {p0, p1}, Lcom/moloco/sdk/internal/error/crash/f;-><init>(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static final a()Lcom/moloco/sdk/internal/error/crash/m;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m$a;->a()Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/Throwable;Ljava/lang/Thread;Lcom/moloco/sdk/internal/error/crash/model/c;J)Lcom/moloco/sdk/internal/error/crash/model/d;
    .locals 45

    move-object/from16 v0, p0

    const-string v1, "throwable"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "thread"

    move-object/from16 v3, p2

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "metadata"

    move-object/from16 v4, p3

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 6
    invoke-virtual/range {p0 .. p1}, Lcom/moloco/sdk/internal/error/crash/f;->a(Ljava/lang/Throwable;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asReversed(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 156
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 158
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v10, 0x0

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "getStackTrace(...)"

    if-eqz v11, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v14, v10, 0x1

    if-gez v10, :cond_0

    .line 159
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v11, Ljava/lang/Throwable;

    .line 160
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_1

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v15

    :cond_1
    const-string v13, "ifEmpty(...)"

    invoke-static {v15, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v9, "getName(...)"

    invoke-static {v13, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v9, 0x2e

    move-object/from16 v24, v1

    const-string v1, ""

    invoke-static {v13, v9, v1}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-nez v9, :cond_2

    const/16 v18, 0x0

    goto :goto_1

    :cond_2
    move-object/from16 v18, v1

    .line 162
    :goto_1
    invoke-virtual {v11}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v19

    .line 163
    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 166
    invoke-static/range {v24 .. v24}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v1

    if-ne v10, v1, :cond_3

    .line 167
    new-instance v13, Lcom/moloco/sdk/internal/error/crash/model/p;

    .line 168
    const-string v1, "UncaughtExceptionHandler"

    const/4 v9, 0x0

    invoke-direct {v13, v1, v9}, Lcom/moloco/sdk/internal/error/crash/model/p;-><init>(Ljava/lang/String;Z)V

    move-object/from16 v21, v13

    goto :goto_2

    :cond_3
    const/16 v21, 0x0

    .line 177
    :goto_2
    invoke-virtual {v11}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    invoke-static {v1, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/moloco/sdk/internal/error/crash/f;->b([Ljava/lang/StackTraceElement;)Lcom/moloco/sdk/internal/error/crash/model/r;

    move-result-object v22

    .line 178
    new-instance v16, Lcom/moloco/sdk/internal/error/crash/model/o;

    move-object/from16 v17, v15

    invoke-direct/range {v16 .. v22}, Lcom/moloco/sdk/internal/error/crash/model/o;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Lcom/moloco/sdk/internal/error/crash/model/p;Lcom/moloco/sdk/internal/error/crash/model/r;)V

    move-object/from16 v1, v16

    .line 329
    invoke-interface {v7, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v10, v14

    move-object/from16 v1, v24

    goto/16 :goto_0

    .line 330
    :cond_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    sub-long/2addr v8, v5

    long-to-double v5, v8

    const-wide v8, 0x412e848000000000L    # 1000000.0

    div-double/2addr v5, v8

    .line 333
    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/n;->a:Lcom/moloco/sdk/internal/error/crash/model/n;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v25

    const/16 v8, 0x3e8

    int-to-long v8, v8

    .line 334
    div-long v26, p4, v8

    .line 335
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->S()Ljava/lang/String;

    move-result-object v31

    .line 336
    new-instance v8, Lcom/moloco/sdk/internal/error/crash/model/m;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->S()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct {v8, v11, v9, v10, v11}, Lcom/moloco/sdk/internal/error/crash/model/m;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 337
    new-instance v9, Lcom/moloco/sdk/internal/error/crash/model/i;

    invoke-direct {v9, v7}, Lcom/moloco/sdk/internal/error/crash/model/i;-><init>(Ljava/util/List;)V

    .line 338
    new-instance v7, Lcom/moloco/sdk/internal/error/crash/model/u;

    .line 340
    new-instance v17, Lcom/moloco/sdk/internal/error/crash/model/s;

    .line 341
    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v18

    .line 343
    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v21

    .line 346
    invoke-virtual {v2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/moloco/sdk/internal/error/crash/f;->b([Ljava/lang/StackTraceElement;)Lcom/moloco/sdk/internal/error/crash/model/r;

    move-result-object v22

    const/16 v20, 0x1

    .line 347
    invoke-direct/range {v17 .. v22}, Lcom/moloco/sdk/internal/error/crash/model/s;-><init>(JZLjava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/r;)V

    .line 348
    invoke-static/range {v17 .. v17}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 349
    invoke-direct {v7, v2}, Lcom/moloco/sdk/internal/error/crash/model/u;-><init>(Ljava/util/List;)V

    .line 361
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->N()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    const/4 v2, 0x0

    :goto_3
    if-eqz v2, :cond_6

    .line 362
    new-instance v11, Lcom/moloco/sdk/internal/error/crash/model/g;

    new-instance v3, Lcom/moloco/sdk/internal/error/crash/model/f;

    const/4 v12, 0x0

    invoke-direct {v3, v12, v2, v10, v12}, Lcom/moloco/sdk/internal/error/crash/model/f;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v11, v2}, Lcom/moloco/sdk/internal/error/crash/model/g;-><init>(Ljava/util/List;)V

    move-object/from16 v36, v11

    goto :goto_4

    :cond_6
    const/16 v36, 0x0

    .line 364
    :goto_4
    new-instance v17, Lcom/moloco/sdk/internal/error/crash/model/b;

    .line 365
    new-instance v18, Lcom/moloco/sdk/internal/error/crash/model/a;

    .line 366
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->y()Ljava/lang/String;

    move-result-object v38

    .line 367
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->z()Ljava/lang/String;

    move-result-object v39

    .line 368
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v40

    .line 369
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->B()Ljava/lang/String;

    move-result-object v41

    .line 370
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->C()Ljava/lang/String;

    move-result-object v42

    move-object/from16 v37, v18

    .line 371
    invoke-direct/range {v37 .. v42}, Lcom/moloco/sdk/internal/error/crash/model/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    new-instance v19, Lcom/moloco/sdk/internal/error/crash/model/h;

    .line 379
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->G()Ljava/lang/String;

    move-result-object v38

    .line 380
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->F()Ljava/lang/String;

    move-result-object v39

    .line 381
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->D()Ljava/lang/String;

    move-result-object v40

    .line 382
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->E()Ljava/lang/String;

    move-result-object v41

    .line 383
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->Q()Ljava/lang/Integer;

    move-result-object v42

    .line 384
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->R()Ljava/lang/Integer;

    move-result-object v43

    .line 385
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->T()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v44

    move-object/from16 v37, v19

    .line 386
    invoke-direct/range {v37 .. v44}, Lcom/moloco/sdk/internal/error/crash/model/h;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V

    .line 395
    new-instance v20, Lcom/moloco/sdk/internal/error/crash/model/j;

    .line 396
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->L()Ljava/lang/String;

    move-result-object v39

    .line 397
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->K()Ljava/lang/String;

    move-result-object v40

    .line 398
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->x()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    const/16 v42, 0x1

    const/16 v43, 0x0

    const/16 v38, 0x0

    move-object/from16 v37, v20

    .line 399
    invoke-direct/range {v37 .. v43}, Lcom/moloco/sdk/internal/error/crash/model/j;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 404
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/model/l;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->P()Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    invoke-direct {v2, v11, v3, v10, v11}, Lcom/moloco/sdk/internal/error/crash/model/l;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 405
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/model/v;

    .line 406
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v12

    .line 407
    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/model/n;->a()Ljava/lang/String;

    move-result-object v1

    const/16 v13, 0x10

    invoke-static {v1, v13}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 408
    invoke-direct {v3, v12, v1}, Lcom/moloco/sdk/internal/error/crash/model/v;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .line 409
    invoke-direct/range {v17 .. v22}, Lcom/moloco/sdk/internal/error/crash/model/b;-><init>(Lcom/moloco/sdk/internal/error/crash/model/a;Lcom/moloco/sdk/internal/error/crash/model/h;Lcom/moloco/sdk/internal/error/crash/model/j;Lcom/moloco/sdk/internal/error/crash/model/l;Lcom/moloco/sdk/internal/error/crash/model/v;)V

    .line 438
    const-string v1, "platform"

    const-string v2, "android"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 439
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Android "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->L()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "OS"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 440
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->z()Ljava/lang/String;

    move-result-object v3

    const-string v12, "App"

    invoke-static {v12, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 441
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->A()Ljava/lang/String;

    move-result-object v12

    const-string v13, "AppVersion"

    invoke-static {v13, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .line 442
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->y()Ljava/lang/String;

    move-result-object v13

    const-string v14, "BundleID"

    invoke-static {v14, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    .line 445
    const-string v14, "appVersionMismatch"

    const-string v15, "false"

    invoke-static {v14, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/4 v15, 0x6

    new-array v15, v15, [Lkotlin/Pair;

    const/16 v23, 0x0

    aput-object v1, v15, v23

    aput-object v2, v15, v10

    const/4 v1, 0x2

    aput-object v3, v15, v1

    const/4 v1, 0x3

    aput-object v12, v15, v1

    const/4 v1, 0x4

    aput-object v13, v15, v1

    const/4 v1, 0x5

    aput-object v14, v15, v1

    .line 446
    invoke-static {v15}, Lkotlin/collections/MapsKt;->linkedMapOf([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    move-result-object v38

    .line 456
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v1

    .line 457
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->H()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    const-string v3, "idfa"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 458
    :cond_7
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->I()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    move-object v13, v2

    goto :goto_5

    :cond_8
    move-object v13, v11

    :goto_5
    if-eqz v13, :cond_9

    const-string v2, "idfv"

    invoke-interface {v1, v2, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 459
    :cond_9
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->O()Ljava/lang/String;

    move-result-object v2

    const-string v3, "regionFormat"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->J()Ljava/lang/String;

    move-result-object v2

    const-string v3, "lowPowerModeEnabled"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/error/crash/model/c;->M()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pid"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%.2f milliseconds"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "format(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 465
    const-string v3, "processingTime"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 470
    invoke-static {v1}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v39

    .line 471
    new-instance v24, Lcom/moloco/sdk/internal/error/crash/model/d;

    const/16 v40, 0x9c

    const/16 v41, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v33, 0x0

    move-object/from16 v35, v7

    move-object/from16 v32, v8

    move-object/from16 v34, v9

    move-object/from16 v37, v17

    invoke-direct/range {v24 .. v41}, Lcom/moloco/sdk/internal/error/crash/model/d;-><init>(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/m;Lcom/moloco/sdk/internal/error/crash/model/t;Lcom/moloco/sdk/internal/error/crash/model/i;Lcom/moloco/sdk/internal/error/crash/model/u;Lcom/moloco/sdk/internal/error/crash/model/g;Lcom/moloco/sdk/internal/error/crash/model/b;Ljava/util/Map;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v24
.end method

.method public final a(Ljava/lang/Throwable;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation

    .line 472
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 473
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v1

    .line 475
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/f;->a:Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/error/crash/m;->j()I

    move-result v2

    :goto_0
    if-eqz p1, :cond_0

    .line 476
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v3, v2, :cond_0

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 477
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final a([Ljava/lang/StackTraceElement;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/StackTraceElement;",
            ")",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/internal/error/crash/model/q;",
            ">;"
        }
    .end annotation

    .line 479
    array-length v0, p1

    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/f;->a:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/moloco/sdk/internal/error/crash/m;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/error/crash/m;->l()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 480
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    add-int/lit8 v0, v0, -0x1

    :goto_0
    const/4 v2, -0x1

    if-ge v2, v0, :cond_2

    .line 482
    aget-object v2, p1, v0

    .line 485
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    const-string v3, "getMethodName(...)"

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 486
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    .line 487
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v6

    .line 489
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v7

    const/4 v8, 0x0

    if-ltz v7, :cond_0

    move-object v7, v3

    goto :goto_1

    :cond_0
    move-object v7, v8

    .line 490
    :goto_1
    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->isNativeMethod()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    if-eqz v3, :cond_1

    move-object v8, v9

    .line 491
    :cond_1
    sget-object v3, Lcom/moloco/sdk/internal/error/crash/o;->a:Lcom/moloco/sdk/internal/error/crash/o;

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v9, "getClassName(...)"

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lcom/moloco/sdk/internal/error/crash/o;->b(Ljava/lang/String;)Z

    move-result v9

    .line 492
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/model/q;

    invoke-direct/range {v3 .. v9}, Lcom/moloco/sdk/internal/error/crash/model/q;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Z)V

    .line 493
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public final b([Ljava/lang/StackTraceElement;)Lcom/moloco/sdk/internal/error/crash/model/r;
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/f;->a([Ljava/lang/StackTraceElement;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_1

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/r;

    invoke-direct {v0, p1}, Lcom/moloco/sdk/internal/error/crash/model/r;-><init>(Ljava/util/List;)V

    return-object v0

    :cond_1
    return-object v1
.end method
