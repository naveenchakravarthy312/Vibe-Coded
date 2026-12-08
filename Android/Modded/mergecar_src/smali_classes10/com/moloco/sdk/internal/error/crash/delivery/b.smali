.class public final Lcom/moloco/sdk/internal/error/crash/delivery/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrashReportDelivery.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrashReportDelivery.kt\ncom/moloco/sdk/internal/error/crash/delivery/CrashReportDeliveryComponents\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,163:1\n1#2:164\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

.field public static volatile b:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/f;",
            ">;"
        }
    .end annotation
.end field

.field public static volatile c:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/a;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/delivery/b;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b:Lkotlin/jvm/functions/Function1;

    .line 20
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->c:Lkotlin/jvm/functions/Function1;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->d:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/delivery/c;
    .locals 7

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/delivery/c;

    .line 4
    new-instance v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/m;

    invoke-direct {v2, p0}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/m;-><init>(Landroid/content/Context;)V

    .line 5
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    invoke-virtual {v0, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->c(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/data/a;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    .line 6
    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/error/crash/delivery/c;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/persistenttransport/l;Lcom/moloco/sdk/internal/error/crash/data/a;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static final d(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/delivery/g;
    .locals 11

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/delivery/g;

    .line 2
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->a:Lcom/moloco/sdk/internal/error/crash/delivery/b;

    invoke-virtual {v0, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->c(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/data/a;

    move-result-object v2

    .line 3
    new-instance v3, Lcom/moloco/sdk/internal/error/crash/data/network/b;

    .line 4
    invoke-virtual {v0, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b(Landroid/content/Context;)Lio/ktor/client/HttpClient;

    move-result-object v4

    .line 7
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/data/network/d;->c:Lcom/moloco/sdk/internal/error/crash/data/network/d$a;

    const-string v5, ""

    invoke-virtual {v0, v5}, Lcom/moloco/sdk/internal/error/crash/data/network/d$a;->a(Ljava/lang/String;)Lcom/moloco/sdk/internal/error/crash/data/network/d;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/error/crash/data/network/d;->a()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v5, v0

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 8
    invoke-direct/range {v3 .. v9}, Lcom/moloco/sdk/internal/error/crash/data/network/b;-><init>(Lio/ktor/client/HttpClient;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/scheduling/DispatcherProvider;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 14
    new-instance v4, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/b$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v6, Lcom/moloco/sdk/internal/error/crash/delivery/b$a;

    new-instance v0, Lcom/moloco/sdk/internal/services/v;

    invoke-direct {v0, p0}, Lcom/moloco/sdk/internal/services/v;-><init>(Landroid/content/Context;)V

    invoke-direct {v6, v0}, Lcom/moloco/sdk/internal/error/crash/delivery/b$a;-><init>(Ljava/lang/Object;)V

    .line 18
    sget-object p0, Lcom/moloco/sdk/service_locator/a$e;->a:Lcom/moloco/sdk/service_locator/a$e;

    invoke-virtual {p0}, Lcom/moloco/sdk/service_locator/a$e;->q()Lkotlin/jvm/functions/Function0;

    move-result-object v7

    .line 19
    new-instance v8, Lcom/moloco/sdk/internal/error/crash/delivery/b$b;

    new-instance p0, Lcom/moloco/sdk/internal/error/crash/i;

    sget-object v0, Lcom/moloco/sdk/acm/recorder/MetricsRecorder;->Companion:Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;

    invoke-virtual {v0}, Lcom/moloco/sdk/acm/recorder/MetricsRecorder$Companion;->withNoMediation()Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moloco/sdk/internal/error/crash/i;-><init>(Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V

    invoke-direct {v8, p0}, Lcom/moloco/sdk/internal/error/crash/delivery/b$b;-><init>(Ljava/lang/Object;)V

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v5, 0x0

    .line 20
    invoke-direct/range {v1 .. v10}, Lcom/moloco/sdk/internal/error/crash/delivery/g;-><init>(Lcom/moloco/sdk/internal/error/crash/data/a;Lcom/moloco/sdk/internal/error/crash/data/network/a;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static final e(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/services/l;

    invoke-direct {v0, p0}, Lcom/moloco/sdk/internal/services/l;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/services/l;->invoke()Lcom/moloco/sdk/internal/services/j;

    move-result-object p0

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/services/j;->c()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/internal/error/crash/delivery/a;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->c:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final a(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/a;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sput-object p1, Lcom/moloco/sdk/internal/error/crash/delivery/b;->c:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final b(Landroid/content/Context;)Lio/ktor/client/HttpClient;
    .locals 2

    .line 1
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object v0, Lcom/moloco/sdk/service_locator/a$j;->a:Lcom/moloco/sdk/service_locator/a$j;

    invoke-virtual {v0}, Lcom/moloco/sdk/service_locator/a$j;->a()Lio/ktor/client/HttpClient;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/moloco/sdk/internal/android_context/b;->a(Landroid/content/Context;)Landroid/content/Context;

    .line 3
    sget-object p1, Lcom/moloco/sdk/service_locator/a$j;->a:Lcom/moloco/sdk/service_locator/a$j;

    invoke-virtual {p1}, Lcom/moloco/sdk/service_locator/a$j;->a()Lio/ktor/client/HttpClient;

    move-result-object v0

    .line 4
    :goto_1
    check-cast v0, Lio/ktor/client/HttpClient;

    return-object v0
.end method

.method public final b()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Landroid/content/Context;",
            "Lcom/moloco/sdk/internal/error/crash/delivery/f;",
            ">;"
        }
    .end annotation

    .line 5
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final b(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/content/Context;",
            "+",
            "Lcom/moloco/sdk/internal/error/crash/delivery/f;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    sput-object p1, Lcom/moloco/sdk/internal/error/crash/delivery/b;->b:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final c(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/data/a;
    .locals 3

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/b;

    .line 2
    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/e;

    sget-object v2, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->a:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;

    invoke-virtual {v2, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;->a(Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;

    move-result-object p1

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->b()Lcom/moloco/sdk/internal/error/crash/data/local/a;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/e;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/a;)V

    .line 3
    sget-object p1, Lcom/moloco/sdk/service_locator/a$e;->a:Lcom/moloco/sdk/service_locator/a$e;

    invoke-virtual {p1}, Lcom/moloco/sdk/service_locator/a$e;->q()Lkotlin/jvm/functions/Function0;

    move-result-object p1

    .line 4
    invoke-direct {v0, v1, p1}, Lcom/moloco/sdk/internal/error/crash/data/b;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/d;Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method
