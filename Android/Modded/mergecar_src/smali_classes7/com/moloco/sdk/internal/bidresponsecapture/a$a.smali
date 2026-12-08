.class public final Lcom/moloco/sdk/internal/bidresponsecapture/a$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/bidresponsecapture/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBidResponseCaptureConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BidResponseCaptureConfig.kt\ncom/moloco/sdk/internal/bidresponsecapture/BidResponseCaptureConfig$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,88:1\n1#2:89\n*E\n"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/bidresponsecapture/a$a;Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/internal/bidresponsecapture/a;ILjava/lang/Object;)Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 19
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->a()Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object p2

    .line 20
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->a(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/internal/bidresponsecapture/a;)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 8

    .line 2
    const-string v2, ""

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->b()Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v0

    return-object v0

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->b()Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v0

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v1, 0x1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a(Lcom/moloco/sdk/internal/bidresponsecapture/a;ZLjava/lang/String;DIILjava/lang/Object;)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v0

    return-object v0
.end method

.method public final a(Lcom/moloco/sdk/Init$SDKInitResponse;)Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 6

    if-eqz p1, :cond_2

    .line 4
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasBidResponseCollectionConfig()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 5
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->getBidResponseCollectionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 9
    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/a;

    .line 10
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getEnabled()Z

    move-result v1

    .line 11
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getUploadUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getUploadUrl(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getSampleRate()D

    move-result-wide v3

    .line 13
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getMaxUploadsPerSession()I

    move-result v5

    if-nez v5, :cond_1

    const/16 p1, 0xa

    goto :goto_1

    .line 16
    :cond_1
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidResponseCollectionConfig;->getMaxUploadsPerSession()I

    move-result p1

    :goto_1
    move v5, p1

    .line 17
    invoke-direct/range {v0 .. v5}, Lcom/moloco/sdk/internal/bidresponsecapture/a;-><init>(ZLjava/lang/String;DI)V

    return-object v0

    .line 18
    :cond_2
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->b()Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object p1

    return-object p1
.end method

.method public final a(Lcom/moloco/sdk/Init$SDKInitResponse;Lcom/moloco/sdk/internal/bidresponsecapture/a;)Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 1

    const-string v0, "buildConfigOverride"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-virtual {p2}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    :cond_0
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;->a(Lcom/moloco/sdk/Init$SDKInitResponse;)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object p1

    return-object p1
.end method

.method public final b()Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 1

    .line 1
    invoke-static {}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a()Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object v0

    return-object v0
.end method
