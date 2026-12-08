.class public final Lcom/moloco/sdk/internal/bidsession/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/moloco/sdk/internal/bidsession/a;

.field public static final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moloco/sdk/internal/bidsession/a;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/bidsession/a;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/bidsession/a;->a:Lcom/moloco/sdk/internal/bidsession/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/moloco/sdk/Init$SDKInitResponse;)Lkotlin/Pair;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/Init$SDKInitResponse;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const-string v0, "response"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->hasBidSessionConfig()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse;->getBidSessionConfig()Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 2
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->getBidSessionInactivityTimeoutMinutes()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    if-lez v1, :cond_2

    int-to-long v1, v1

    const-wide/32 v3, 0xea60

    mul-long/2addr v1, v3

    goto :goto_2

    :cond_2
    const-wide/32 v1, 0x1b7740

    :goto_2
    if-eqz p1, :cond_3

    .line 4
    invoke-virtual {p1}, Lcom/moloco/sdk/Init$SDKInitResponse$BidSessionConfig;->getEnabled()Z

    move-result v0

    :cond_3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method
