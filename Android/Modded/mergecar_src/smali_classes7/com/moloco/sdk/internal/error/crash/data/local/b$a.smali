.class public Lcom/moloco/sdk/internal/error/crash/data/local/b$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/error/crash/data/local/b;->a(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:J

.field public final synthetic b:I

.field public final synthetic c:Lcom/moloco/sdk/internal/error/crash/data/local/b;


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;JI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$createdBeforeMs",
            "val$maxAttempts"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    iput-wide p2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->a:J

    iput p4, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Integer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v0}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->e(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 3
    iget-wide v1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->a:J

    const/4 v3, 0x1

    invoke-interface {v0, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 5
    iget v1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->b:I

    int-to-long v1, v1

    const/4 v3, 0x2

    invoke-interface {v0, v3, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 6
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v1}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/RoomDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 8
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 9
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 13
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->e(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-object v1

    :catchall_0
    move-exception v1

    .line 14
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/RoomDatabase;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 15
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->c:Lcom/moloco/sdk/internal/error/crash/data/local/b;

    invoke-static {v2}, Lcom/moloco/sdk/internal/error/crash/data/local/b;->e(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 16
    throw v1
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;->a()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
