.class public final Lcom/moloco/sdk/internal/error/crash/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J = 0x5265c00L


# direct methods
.method public static final a(ZIILkotlin/ranges/IntRange;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 50
    invoke-static {p1, p3}, Lkotlin/ranges/RangesKt;->coerceIn(ILkotlin/ranges/ClosedRange;)I

    move-result p0

    return p0

    :cond_0
    return p2
.end method

.method public static final a(Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;)Lcom/moloco/sdk/internal/error/crash/m;
    .locals 14

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m$a;->a()Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object v0

    .line 2
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/m;

    .line 3
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxStoredReports()Z

    move-result v2

    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxStoredReports()I

    move-result v3

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->m()I

    move-result v4

    new-instance v5, Lkotlin/ranges/IntRange;

    const/16 v6, 0xc8

    const/4 v7, 0x1

    invoke-direct {v5, v7, v6}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-static {v2, v3, v4, v5}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v2

    .line 4
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxDeliveryAttempts()Z

    move-result v3

    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxDeliveryAttempts()I

    move-result v4

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->k()I

    move-result v5

    new-instance v6, Lkotlin/ranges/IntRange;

    const/16 v8, 0x32

    invoke-direct {v6, v7, v8}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-static {v3, v4, v5, v6}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v3

    .line 6
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasReportTtlDays()Z

    move-result v4

    .line 7
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getReportTtlDays()I

    move-result v5

    .line 8
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->o()J

    move-result-wide v8

    const-wide/32 v10, 0x5265c00

    div-long/2addr v8, v10

    long-to-int v6, v8

    .line 9
    new-instance v8, Lkotlin/ranges/IntRange;

    const/16 v9, 0x5a

    invoke-direct {v8, v7, v9}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 10
    invoke-static {v4, v5, v6, v8}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v4

    int-to-long v4, v4

    mul-long/2addr v4, v10

    .line 17
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxAnrsPerScan()Z

    move-result v6

    .line 18
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxAnrsPerScan()I

    move-result v8

    .line 19
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->i()I

    move-result v9

    .line 21
    new-instance v10, Lkotlin/ranges/IntRange;

    const/16 v11, 0x10

    invoke-direct {v10, v7, v11}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 22
    invoke-static {v6, v8, v9, v10}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v6

    .line 29
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxThreadsPerAnr()Z

    move-result v8

    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxThreadsPerAnr()I

    move-result v9

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->n()I

    move-result v10

    new-instance v11, Lkotlin/ranges/IntRange;

    const/16 v12, 0xfa

    invoke-direct {v11, v7, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-static {v8, v9, v10, v11}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v8

    .line 33
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxFramesPerStack()Z

    move-result v9

    .line 34
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxFramesPerStack()I

    move-result v10

    .line 35
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->l()I

    move-result v11

    .line 36
    new-instance v13, Lkotlin/ranges/IntRange;

    invoke-direct {v13, v7, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 37
    invoke-static {v9, v10, v11, v13}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result v9

    .line 44
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->hasMaxCauseDepth()Z

    move-result v10

    .line 45
    invoke-virtual {p0}, Lcom/moloco/sdk/Init$SDKInitResponse$CrashReportingConfig;->getMaxCauseDepth()I

    move-result p0

    .line 46
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/m;->j()I

    move-result v0

    .line 47
    new-instance v11, Lkotlin/ranges/IntRange;

    const/16 v12, 0x14

    invoke-direct {v11, v7, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 48
    invoke-static {v10, p0, v0, v11}, Lcom/moloco/sdk/internal/error/crash/n;->a(ZIILkotlin/ranges/IntRange;)I

    move-result p0

    move v7, v8

    move v8, v9

    move v9, p0

    .line 49
    invoke-direct/range {v1 .. v9}, Lcom/moloco/sdk/internal/error/crash/m;-><init>(IIJIIII)V

    return-object v1
.end method
