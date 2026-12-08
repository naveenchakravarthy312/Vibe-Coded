.class public abstract Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;
.super Landroidx/room/RoomDatabase;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008!\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\t\u0008\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000f\u0010\u0005\u001a\u00020\u0004H&\u00a2\u0006\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "()V",
        "Lcom/moloco/sdk/internal/error/crash/data/local/a;",
        "b",
        "()Lcom/moloco/sdk/internal/error/crash/data/local/a;",
        "a",
        "moloco-sdk_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;

.field public static final b:I = 0x0

.field public static final c:Ljava/lang/String; = "moloco-crash-reports-db"

.field public static volatile d:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->a:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method

.method public static final synthetic a()Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->d:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;

    return-object v0
.end method

.method public static final synthetic a(Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;)V
    .locals 0

    .line 2
    sput-object p0, Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;->d:Lcom/moloco/sdk/internal/error/crash/data/local/CrashReportDb;

    return-void
.end method


# virtual methods
.method public abstract b()Lcom/moloco/sdk/internal/error/crash/data/local/a;
.end method
