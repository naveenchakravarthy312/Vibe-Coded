.class public final Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;
.super Landroidx/work/CoroutineWorker;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$a;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u0001\u0018\u0000 \u00102\u00020\u0001:\u0001\u0010B\u0017\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010\t\u001a\u00020\u0008H\u0096@\u00a2\u0006\u0004\u0008\t\u0010\nJ)\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\r2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u000bH\u0002\u00a2\u0006\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;",
        "Landroidx/work/CoroutineWorker;",
        "Landroid/content/Context;",
        "appContext",
        "Landroidx/work/WorkerParameters;",
        "params",
        "<init>",
        "(Landroid/content/Context;Landroidx/work/WorkerParameters;)V",
        "Landroidx/work/ListenableWorker$Result;",
        "doWork",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "",
        "rowId",
        "",
        "eventId",
        "notBeforeMs",
        "a",
        "(JLjava/lang/String;Ljava/lang/Long;)Landroidx/work/ListenableWorker$Result;",
        "moloco-sdk_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$a;

.field public static final b:I = 0x0

.field public static final c:Ljava/lang/String; = "CrashReportUploadWorker"

.field public static final d:J = -0x1L

.field public static final e:I = 0xa

.field public static final f:Ljava/lang/String; = "crash_report_row_id"

.field public static final g:Ljava/lang/String; = "crash_report_event_id"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;->a:Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 1

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "params"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2}, Landroidx/work/CoroutineWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public final a(JLjava/lang/String;Ljava/lang/Long;)Landroidx/work/ListenableWorker$Result;
    .locals 9

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-eqz p4, :cond_0

    .line 2
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-lez v2, :cond_0

    .line 5
    sget-object v2, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a()Lkotlin/jvm/functions/Function1;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/work/CoroutineWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/moloco/sdk/internal/error/crash/delivery/a;

    .line 6
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v7, v4, v0

    move-wide v4, p1

    move-object v6, p3

    invoke-interface/range {v3 .. v8}, Lcom/moloco/sdk/internal/error/crash/delivery/a;->a(JLjava/lang/String;J)V

    .line 7
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object p1

    .line 8
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 12
    :cond_0
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->retry()Landroidx/work/ListenableWorker$Result;

    move-result-object p1

    .line 13
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method public doWork(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroidx/work/ListenableWorker$Result;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "getApplicationContext(...)"

    const-string v3, "Crash report dropped: "

    instance-of v4, v0, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;

    if-eqz v4, :cond_0

    move-object v4, v0

    check-cast v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;

    iget v5, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->f:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->f:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;

    invoke-direct {v4, v1, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;-><init>(Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 1
    iget v6, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->f:I

    const/16 v7, 0xa

    const/4 v8, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v8, :cond_1

    iget-wide v5, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->c:J

    iget-object v2, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->a:Ljava/lang/Object;

    check-cast v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;

    :try_start_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    .line 2
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3
    :try_start_1
    invoke-virtual {v1}, Landroidx/work/CoroutineWorker;->getInputData()Landroidx/work/Data;

    move-result-object v0

    const-string v6, "crash_report_row_id"

    const-wide/16 v9, -0x1

    invoke-virtual {v0, v6, v9, v10}, Landroidx/work/Data;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 4
    invoke-virtual {v1}, Landroidx/work/CoroutineWorker;->getInputData()Landroidx/work/Data;

    move-result-object v0

    const-string v6, "crash_report_event_id"

    invoke-virtual {v0, v6}, Landroidx/work/Data;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7
    sget-object v6, Lcom/moloco/sdk/internal/error/crash/delivery/d;->a:Lcom/moloco/sdk/internal/error/crash/delivery/d;

    invoke-virtual {v1}, Landroidx/work/CoroutineWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Lcom/moloco/sdk/internal/error/crash/delivery/d;->b(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v13, 0x0

    .line 8
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v6, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 10
    sget-object v14, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v15, "CrashReportUploadWorker"

    const-string v16, "Crash report delivery disabled by last-known config \u2014 stopping"

    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v14 .. v20}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 11
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->failure()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    :cond_3
    if-nez v6, :cond_5

    .line 15
    sget-object v8, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v9, "CrashReportUploadWorker"

    const-string v10, "Crash report delivery deferred \u2014 config not yet known"

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v8 .. v14}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 16
    invoke-virtual {v1}, Landroidx/work/CoroutineWorker;->getRunAttemptCount()I

    move-result v0

    if-lt v0, v7, :cond_4

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->failure()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 17
    :cond_4
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->retry()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 19
    :cond_5
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v6, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    cmp-long v6, v11, v9

    if-eqz v6, :cond_b

    if-nez v0, :cond_6

    goto/16 :goto_2

    .line 22
    :cond_6
    sget-object v6, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b()Lkotlin/jvm/functions/Function1;

    move-result-object v6

    invoke-virtual {v1}, Landroidx/work/CoroutineWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/delivery/f;

    .line 23
    const-string v6, "workmanager"

    iput-object v1, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->a:Ljava/lang/Object;

    iput-object v0, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->b:Ljava/lang/Object;

    iput-wide v11, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->c:J

    iput v8, v4, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker$b;->f:I

    invoke-interface {v2, v11, v12, v6, v4}, Lcom/moloco/sdk/internal/error/crash/delivery/f;->a(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v2, v5, :cond_7

    return-object v5

    :cond_7
    move-object v4, v2

    move-object v2, v0

    move-object v0, v4

    move-object v4, v1

    move-wide v5, v11

    .line 24
    :goto_1
    :try_start_2
    check-cast v0, Lcom/moloco/sdk/internal/error/crash/delivery/e;

    .line 46
    instance-of v8, v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$a;

    if-eqz v8, :cond_8

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 47
    :cond_8
    instance-of v8, v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;

    if-eqz v8, :cond_9

    .line 48
    sget-object v9, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const-string v10, "CrashReportUploadWorker"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/delivery/e$b;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v15}, Lcom/moloco/sdk/internal/MolocoLogger;->info$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 49
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 51
    :cond_9
    instance-of v3, v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    if-eqz v3, :cond_a

    check-cast v0, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/delivery/e$c;->a()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v5, v6, v2, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/CrashReportUploadWorker;->a(JLjava/lang/String;Ljava/lang/Long;)Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 52
    :cond_a
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_3

    .line 53
    :cond_b
    :goto_2
    :try_start_3
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->success()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0

    .line 54
    :cond_c
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v4, v1

    :goto_3
    move-object v11, v0

    .line 85
    sget-object v8, Lcom/moloco/sdk/internal/MolocoLogger;->INSTANCE:Lcom/moloco/sdk/internal/MolocoLogger;

    const/16 v13, 0x8

    const/4 v14, 0x0

    const-string v9, "CrashReportUploadWorker"

    const-string v10, "Crash report delivery attempt failed"

    const/4 v12, 0x0

    invoke-static/range {v8 .. v14}, Lcom/moloco/sdk/internal/MolocoLogger;->error$default(Lcom/moloco/sdk/internal/MolocoLogger;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    .line 86
    invoke-virtual {v4}, Landroidx/work/CoroutineWorker;->getRunAttemptCount()I

    move-result v0

    if-lt v0, v7, :cond_d

    invoke-static {}, Landroidx/work/ListenableWorker$Result;->failure()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    goto :goto_4

    :cond_d
    invoke-static {}, Landroidx/work/ListenableWorker$Result;->retry()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    :goto_4
    return-object v0
.end method
