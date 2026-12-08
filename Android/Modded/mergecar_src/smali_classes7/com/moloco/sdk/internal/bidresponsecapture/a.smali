.class public final Lcom/moloco/sdk/internal/bidresponsecapture/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/bidresponsecapture/a$a;
    }
.end annotation


# static fields
.field public static final e:Lcom/moloco/sdk/internal/bidresponsecapture/a$a;

.field public static final f:I = 0x0

.field public static final g:Ljava/lang/String; = "https://sdkopmetrics-us.dsp-api.moloco.com/v1/sdk/upload/bid_response"

.field public static final h:I = 0xa

.field public static final i:Lcom/moloco/sdk/internal/bidresponsecapture/a;


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;

.field public final c:D

.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v0, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/bidresponsecapture/a$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->e:Lcom/moloco/sdk/internal/bidresponsecapture/a$a;

    .line 1
    new-instance v2, Lcom/moloco/sdk/internal/bidresponsecapture/a;

    const-wide/16 v5, 0x0

    const/16 v7, 0xa

    const/4 v3, 0x0

    .line 2
    const-string v4, "https://sdkopmetrics-us.dsp-api.moloco.com/v1/sdk/upload/bid_response"

    invoke-direct/range {v2 .. v7}, Lcom/moloco/sdk/internal/bidresponsecapture/a;-><init>(ZLjava/lang/String;DI)V

    sput-object v2, Lcom/moloco/sdk/internal/bidresponsecapture/a;->i:Lcom/moloco/sdk/internal/bidresponsecapture/a;

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;DI)V
    .locals 1

    const-string v0, "uploadUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    .line 4
    iput-wide p3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    .line 5
    iput p5, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    return-void
.end method

.method public static final synthetic a()Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 1

    .line 3
    sget-object v0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->i:Lcom/moloco/sdk/internal/bidresponsecapture/a;

    return-object v0
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/bidresponsecapture/a;ZLjava/lang/String;DIILjava/lang/Object;)Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 2
    iget-boolean p1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-wide p3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    iget p5, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    :cond_3
    move p7, p5

    move-wide p5, p3

    move p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p7}, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a(ZLjava/lang/String;DI)Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(ZLjava/lang/String;DI)Lcom/moloco/sdk/internal/bidresponsecapture/a;
    .locals 7

    .line 1
    const-string v0, "uploadUrl"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/moloco/sdk/internal/bidresponsecapture/a;

    move v2, p1

    move-object v3, p2

    move-wide v4, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/bidresponsecapture/a;-><init>(ZLjava/lang/String;DI)V

    return-object v1
.end method

.method public final b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    return v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final d()D
    .locals 2

    iget-wide v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    return-wide v0
.end method

.method public final e()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;

    iget-boolean v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    iget-boolean v3, p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    iget-object v3, p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    iget-wide v5, p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    iget p1, p1, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final f()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    return v0
.end method

.method public final g()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    return v0
.end method

.method public final h()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BidResponseCaptureConfig(enabled="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->a:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", uploadUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sampleRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->c:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxUploadsPerSession="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/bidresponsecapture/a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
