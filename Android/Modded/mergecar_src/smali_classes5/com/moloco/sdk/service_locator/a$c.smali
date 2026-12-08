.class public final Lcom/moloco/sdk/service_locator/a$c;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/service_locator/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/service_locator/a$c;

.field public static final b:Lkotlin/Lazy;

.field public static final c:Lkotlin/Lazy;

.field public static final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/service_locator/a$c;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$c;-><init>()V

    sput-object v0, Lcom/moloco/sdk/service_locator/a$c;->a:Lcom/moloco/sdk/service_locator/a$c;

    .line 1
    new-instance v0, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/service_locator/a$c;->b:Lkotlin/Lazy;

    .line 7
    new-instance v0, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/service_locator/a$c;->c:Lkotlin/Lazy;

    const/16 v0, 0x8

    sput v0, Lcom/moloco/sdk/service_locator/a$c;->d:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a()Lcom/moloco/sdk/internal/bidresponsecapture/b;
    .locals 4

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/b;

    new-instance v1, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda0;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/b;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public static final b()Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 4

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->e:Lcom/moloco/sdk/internal/bidresponsecapture/a$a;

    sget-object v1, Lcom/moloco/sdk/service_locator/a$g;->a:Lcom/moloco/sdk/service_locator/a$g;

    invoke-virtual {v1}, Lcom/moloco/sdk/service_locator/a$g;->b()Lcom/moloco/sdk/internal/services/init/k;

    move-result-object v1

    invoke-interface {v1}, Lcom/moloco/sdk/internal/services/init/k;->a()Lcom/moloco/sdk/Init$SDKInitResponse;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3, v2}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->a(Lcom/moloco/sdk/internal/bidresponsecapture/a$a;Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/internal/bidresponsecapture/a;ILjava/lang/Object;)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v0

    return-object v0
.end method

.method public static final e()Lcom/moloco/sdk/internal/bidresponsecapture/e;
    .locals 7

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/e;

    .line 2
    sget-object v1, Lcom/moloco/sdk/service_locator/a$j;->a:Lcom/moloco/sdk/service_locator/a$j;

    invoke-virtual {v1}, Lcom/moloco/sdk/service_locator/a$j;->a()Lio/ktor/client/HttpClient;

    move-result-object v1

    .line 3
    sget-object v2, Lcom/moloco/sdk/service_locator/a$c;->a:Lcom/moloco/sdk/service_locator/a$c;

    invoke-virtual {v2}, Lcom/moloco/sdk/service_locator/a$c;->c()Lcom/moloco/sdk/internal/bidresponsecapture/b;

    move-result-object v2

    new-instance v3, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/moloco/sdk/service_locator/a$c$$ExternalSyntheticLambda1;-><init>()V

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v4, 0x0

    .line 4
    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/internal/bidresponsecapture/e;-><init>(Lio/ktor/client/HttpClient;Lcom/moloco/sdk/internal/bidresponsecapture/b;Lkotlin/jvm/functions/Function0;Lkotlinx/coroutines/CoroutineScope;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public static final f()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$g;->a:Lcom/moloco/sdk/service_locator/a$g;

    invoke-virtual {v0}, Lcom/moloco/sdk/service_locator/a$g;->b()Lcom/moloco/sdk/internal/services/init/k;

    move-result-object v0

    invoke-interface {v0}, Lcom/moloco/sdk/internal/services/init/k;->a()Lcom/moloco/sdk/Init$SDKInitResponse;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moloco/sdk/Init$SDKInitResponse;->getPublisherId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public final c()Lcom/moloco/sdk/internal/bidresponsecapture/b;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$c;->b:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/bidresponsecapture/b;

    return-object v0
.end method

.method public final d()Lcom/moloco/sdk/internal/bidresponsecapture/d;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/service_locator/a$c;->c:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/bidresponsecapture/d;

    return-object v0
.end method
