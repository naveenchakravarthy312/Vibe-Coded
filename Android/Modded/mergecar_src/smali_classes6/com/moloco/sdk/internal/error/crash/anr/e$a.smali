.class public final Lcom/moloco/sdk/internal/error/crash/anr/e$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/error/crash/anr/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final f:I = 0x8


# instance fields
.field public final a:I

.field public final b:J

.field public final c:I

.field public final d:Ljava/lang/String;

.field public final e:Ljava/io/InputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IJILjava/lang/String;Ljava/io/InputStream;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->a:I

    .line 3
    iput-wide p2, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->b:J

    .line 4
    iput p4, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->c:I

    .line 5
    iput-object p5, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d:Ljava/lang/String;

    .line 7
    iput-object p6, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->e:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final b()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->c:I

    return v0
.end method

.method public final c()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->a:I

    return v0
.end method

.method public final d()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->b:J

    return-wide v0
.end method

.method public final e()Ljava/io/InputStream;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/anr/e$a;->e:Ljava/io/InputStream;

    return-object v0
.end method
