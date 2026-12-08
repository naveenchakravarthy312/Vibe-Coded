.class public final Lcom/moloco/sdk/internal/error/crash/m;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/m$a;
    }
.end annotation


# static fields
.field public static final h:Lcom/moloco/sdk/internal/error/crash/m$a;

.field public static final i:I = 0x0

.field public static final j:Lcom/moloco/sdk/internal/error/crash/m;

.field public static final k:J = 0x5265c00L


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/m$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/m$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/m;->h:Lcom/moloco/sdk/internal/error/crash/m$a;

    .line 1
    new-instance v2, Lcom/moloco/sdk/internal/error/crash/m;

    const/16 v9, 0xfa

    const/16 v10, 0x14

    const/16 v3, 0x14

    const/16 v4, 0xa

    const-wide/32 v5, 0x337f9800

    const/4 v7, 0x5

    const/16 v8, 0x28

    .line 2
    invoke-direct/range {v2 .. v10}, Lcom/moloco/sdk/internal/error/crash/m;-><init>(IIJIIII)V

    sput-object v2, Lcom/moloco/sdk/internal/error/crash/m;->j:Lcom/moloco/sdk/internal/error/crash/m;

    return-void
.end method

.method public constructor <init>(IIJIIII)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    .line 5
    iput p2, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    .line 7
    iput-wide p3, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    .line 9
    iput p5, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    .line 11
    iput p6, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    .line 13
    iput p7, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    .line 15
    iput p8, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    return-void
.end method

.method public static final synthetic a()Lcom/moloco/sdk/internal/error/crash/m;
    .locals 1

    .line 3
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/m;->j:Lcom/moloco/sdk/internal/error/crash/m;

    return-object v0
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/error/crash/m;IIJIIIIILjava/lang/Object;)Lcom/moloco/sdk/internal/error/crash/m;
    .locals 0

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_0

    .line 2
    iget p1, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    iget p2, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    iget-wide p3, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    iget p5, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    iget p6, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    :cond_4
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_5

    iget p7, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    :cond_5
    and-int/lit8 p9, p9, 0x40

    if-eqz p9, :cond_6

    iget p8, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    :cond_6
    move p9, p7

    move p10, p8

    move p7, p5

    move p8, p6

    move-wide p5, p3

    move p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p10}, Lcom/moloco/sdk/internal/error/crash/m;->a(IIJIIII)Lcom/moloco/sdk/internal/error/crash/m;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(IIJIIII)Lcom/moloco/sdk/internal/error/crash/m;
    .locals 9

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/m;

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/moloco/sdk/internal/error/crash/m;-><init>(IIJIIII)V

    return-object v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    return v0
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    return v0
.end method

.method public final d()J
    .locals 2

    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    return-wide v0
.end method

.method public final e()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/moloco/sdk/internal/error/crash/m;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/moloco/sdk/internal/error/crash/m;

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    iget v3, p1, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    iget v3, p1, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    iget-wide v5, p1, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    iget v3, p1, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    iget v3, p1, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    iget v3, p1, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    iget p1, p1, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    if-eq v1, p1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final f()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    return v0
.end method

.method public final g()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    return v0
.end method

.method public final h()I
    .locals 1

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final i()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    return v0
.end method

.method public final j()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    return v0
.end method

.method public final k()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    return v0
.end method

.method public final l()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    return v0
.end method

.method public final m()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    return v0
.end method

.method public final n()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    return v0
.end method

.method public final o()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CrashReportingTunables(maxStoredReports="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxDeliveryAttempts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reportTtlMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxAnrsPerScan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxThreadsPerAnr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxFramesPerStack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxCauseChainDepth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/m;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
