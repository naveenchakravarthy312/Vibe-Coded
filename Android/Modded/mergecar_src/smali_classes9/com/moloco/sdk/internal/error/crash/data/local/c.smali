.class public final Lcom/moloco/sdk/internal/error/crash/data/local/c;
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
    iput-wide p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->a:J

    .line 5
    iput-object p3, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->b:Ljava/lang/String;

    .line 7
    iput-object p4, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->c:Ljava/lang/String;

    .line 10
    iput-object p5, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->d:Ljava/lang/String;

    .line 17
    iput-object p6, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->e:Ljava/lang/String;

    .line 19
    iput-wide p7, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->f:J

    .line 22
    iput p9, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->g:I

    .line 25
    iput-wide p10, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->h:J

    .line 27
    iput-wide p12, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->i:J

    return-void
.end method

.method public synthetic constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 18

    move/from16 v0, p14

    and-int/lit8 v1, v0, 0x1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    move-wide v5, v2

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p1

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    move v13, v1

    goto :goto_1

    :cond_1
    move/from16 v13, p9

    :goto_1
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_2

    move-wide v14, v2

    goto :goto_2

    :cond_2
    move-wide/from16 v14, p10

    :goto_2
    move-object/from16 v4, p0

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-wide/from16 v11, p7

    move-wide/from16 v16, p12

    .line 28
    invoke-direct/range {v4 .. v17}, Lcom/moloco/sdk/internal/error/crash/data/local/c;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJJ)V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->g:I

    return v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final c()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->f:J

    return-wide v0
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->i:J

    return-wide v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final f()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->a:J

    return-wide v0
.end method

.method public final g()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->h:J

    return-wide v0
.end method

.method public final h()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/c;->e:Ljava/lang/String;

    return-object v0
.end method
