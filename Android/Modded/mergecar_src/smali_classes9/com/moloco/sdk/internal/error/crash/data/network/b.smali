.class public final Lcom/moloco/sdk/internal/error/crash/data/network/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/data/network/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/data/network/b$b;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportNetworkDataSource.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportNetworkDataSource.kt\ncom/moloco/sdk/internal/error/crash/data/network/CrashReportNetworkDataSourceImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,128:1\n1#2:129\n*E\n"
.end annotation


# static fields
.field public static final e:Lcom/moloco/sdk/internal/error/crash/data/network/b$b;

.field public static final f:I

.field public static final g:Ljava/lang/String; = "CrashReportNetworkDataSource"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final h:J = 0x2710L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final i:I = 0x1ad
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final j:Ljava/lang/String; = "EEE, dd MMM yyyy HH:mm:ss zzz"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final k:Ljava/lang/String; = "gzip"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field public final a:Lio/ktor/client/HttpClient;

.field public final b:Ljava/lang/String;

.field public final c:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/network/b$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/data/network/b$b;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->e:Lcom/moloco/sdk/internal/error/crash/data/network/b$b;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->f:I

    return-void
.end method

.method public constructor <init>(Lio/ktor/client/HttpClient;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/ktor/client/HttpClient;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;",
            ")V"
        }
    .end annotation

    const-string v0, "httpClient"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nowMillis"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcherProvider"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->a:Lio/ktor/client/HttpClient;

    .line 8
    iput-object p2, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->b:Ljava/lang/String;

    .line 9
    iput-object p3, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->c:Lkotlin/jvm/functions/Function0;

    .line 10
    iput-object p4, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->d:Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    return-void
.end method

.method public synthetic constructor <init>(Lio/ktor/client/HttpClient;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    .line 11
    sget-object p3, Lcom/moloco/sdk/internal/error/crash/data/network/b$a;->a:Lcom/moloco/sdk/internal/error/crash/data/network/b$a;

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    .line 12
    invoke-static {}, Lcom/moloco/sdk/internal/scheduling/b;->a()Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    move-result-object p4

    .line 13
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/error/crash/data/network/b;-><init>(Lio/ktor/client/HttpClient;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;)V

    return-void
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/data/network/b;Lio/ktor/client/statement/HttpResponse;)Lcom/moloco/sdk/internal/error/crash/data/network/c;
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/network/b;->a(Lio/ktor/client/statement/HttpResponse;)Lcom/moloco/sdk/internal/error/crash/data/network/c;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/data/network/b;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/data/network/b;[B)[B
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/network/b;->a([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic b(Lcom/moloco/sdk/internal/error/crash/data/network/b;)Lio/ktor/client/HttpClient;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->a:Lio/ktor/client/HttpClient;

    return-object p0
.end method


# virtual methods
.method public final a(Lio/ktor/client/statement/HttpResponse;)Lcom/moloco/sdk/internal/error/crash/data/network/c;
    .locals 2

    .line 5
    invoke-virtual {p1}, Lio/ktor/client/statement/HttpResponse;->getStatus()Lio/ktor/http/HttpStatusCode;

    move-result-object v0

    invoke-virtual {v0}, Lio/ktor/http/HttpStatusCode;->getValue()I

    move-result v0

    const/16 v1, 0xc8

    if-gt v1, v0, :cond_0

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_0

    .line 7
    sget-object p1, Lcom/moloco/sdk/internal/error/crash/data/network/c$d;->a:Lcom/moloco/sdk/internal/error/crash/data/network/c$d;

    return-object p1

    :cond_0
    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_1

    .line 9
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/network/c$b;

    invoke-virtual {p1}, Lio/ktor/client/statement/HttpResponse;->getHeaders()Lio/ktor/http/Headers;

    move-result-object p1

    sget-object v1, Lio/ktor/http/HttpHeaders;->INSTANCE:Lio/ktor/http/HttpHeaders;

    invoke-virtual {v1}, Lio/ktor/http/HttpHeaders;->getRetryAfter()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/ktor/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/network/b;->a(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/moloco/sdk/internal/error/crash/data/network/c$b;-><init>(Ljava/lang/Long;)V

    return-object v0

    :cond_1
    const/16 p1, 0x190

    if-gt p1, v0, :cond_2

    const/16 p1, 0x1f4

    if-ge v0, p1, :cond_2

    .line 10
    new-instance p1, Lcom/moloco/sdk/internal/error/crash/data/network/c$a;

    invoke-direct {p1, v0}, Lcom/moloco/sdk/internal/error/crash/data/network/c$a;-><init>(I)V

    return-object p1

    .line 11
    :cond_2
    sget-object p1, Lcom/moloco/sdk/internal/error/crash/data/network/c$c;->a:Lcom/moloco/sdk/internal/error/crash/data/network/c$c;

    return-object p1
.end method

.method public final a(Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 12
    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    move-object p1, v0

    :cond_2
    if-nez p1, :cond_3

    return-object v0

    .line 13
    :cond_3
    invoke-static {p1}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const/16 p1, 0x3e8

    int-to-double v4, p1

    mul-double/2addr v0, v4

    double-to-long v0, v0

    .line 14
    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 17
    :cond_4
    :try_start_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v4, "EEE, dd MMM yyyy HH:mm:ss zzz"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 18
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->c:Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {v4, v5, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_5
    return-object v0
.end method

.method public a(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/data/network/c;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/network/b;->d:Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;

    invoke-interface {v0}, Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;->getIo()Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/network/b$c;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, p0, v2}, Lcom/moloco/sdk/internal/error/crash/data/network/b$c;-><init>(Ljava/lang/String;[BLcom/moloco/sdk/internal/error/crash/data/network/b;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final a([B)[B
    .locals 2

    .line 19
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p1

    div-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 20
    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_0
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 21
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v0, "toByteArray(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :catchall_0
    move-exception p1

    .line 22
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method
