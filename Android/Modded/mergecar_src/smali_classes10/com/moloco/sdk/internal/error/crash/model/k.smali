.class public final Lcom/moloco/sdk/internal/error/crash/model/k;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final j:I


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:J

.field public final g:I

.field public final h:J

.field public final i:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJJ)V
    .locals 1

    const-string v0, "eventId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportJson"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "crashAppVersion"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportingUrl"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-wide p1, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->a:J

    .line 3
    iput-object p3, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->b:Ljava/lang/String;

    .line 4
    iput-object p4, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->c:Ljava/lang/String;

    .line 5
    iput-object p5, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->d:Ljava/lang/String;

    .line 6
    iput-object p6, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->e:Ljava/lang/String;

    .line 7
    iput-wide p7, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->f:J

    .line 8
    iput p9, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->g:I

    .line 9
    iput-wide p10, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->h:J

    .line 10
    iput-wide p12, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->i:J

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->g:I

    return v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final c()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->f:J

    return-wide v0
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->i:J

    return-wide v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final f()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->a:J

    return-wide v0
.end method

.method public final g()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->h:J

    return-wide v0
.end method

.method public final h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/model/k;->e:Ljava/lang/String;

    return-object v0
.end method
