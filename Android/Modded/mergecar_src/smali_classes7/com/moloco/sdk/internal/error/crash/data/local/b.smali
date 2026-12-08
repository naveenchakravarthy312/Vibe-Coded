.class public final Lcom/moloco/sdk/internal/error/crash/data/local/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/internal/error/crash/data/local/a;


# instance fields
.field public final a:Landroidx/room/RoomDatabase;

.field public final b:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lcom/moloco/sdk/internal/error/crash/data/local/c;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Landroidx/room/SharedSQLiteStatement;

.field public final d:Landroidx/room/SharedSQLiteStatement;

.field public final e:Landroidx/room/SharedSQLiteStatement;

.field public final f:Landroidx/room/SharedSQLiteStatement;

.field public final g:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "__db"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    .line 3
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$d;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$d;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b:Landroidx/room/EntityInsertionAdapter;

    .line 38
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$e;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$e;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->c:Landroidx/room/SharedSQLiteStatement;

    .line 45
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$f;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$f;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->d:Landroidx/room/SharedSQLiteStatement;

    .line 52
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$g;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$g;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->e:Landroidx/room/SharedSQLiteStatement;

    .line 59
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$h;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$h;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->f:Landroidx/room/SharedSQLiteStatement;

    .line 66
    new-instance v0, Lcom/moloco/sdk/internal/error/crash/data/local/b$i;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/error/crash/data/local/b$i;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->g:Landroidx/room/SharedSQLiteStatement;

    return-void
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->d:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method public static synthetic b(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/RoomDatabase;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method public static b()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 7
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic c(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->e:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method public static synthetic d(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->f:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method public static synthetic e(Lcom/moloco/sdk/internal/error/crash/data/local/b;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->g:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method


# virtual methods
.method public a()I
    .locals 4

    .line 29
    const-string v0, "SELECT COUNT(*) FROM crash_reports"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 30
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 31
    iget-object v2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 34
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 35
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 42
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    return v1

    :catchall_0
    move-exception v1

    .line 43
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 44
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 45
    throw v1
.end method

.method public a(Lcom/moloco/sdk/internal/error/crash/data/local/c;)J
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "entity"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 3
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 5
    :try_start_0
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->b:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnId(Ljava/lang/Object;)J

    move-result-wide v0

    .line 6
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-wide v0

    :catchall_0
    move-exception p1

    .line 10
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 11
    throw p1
.end method

.method public a(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "createdBeforeMs",
            "maxAttempts",
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/moloco/sdk/internal/error/crash/data/local/b$a;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;JI)V

    const/4 p1, 0x1

    invoke-static {v0, p1, v1, p4}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "id",
            "notBeforeMs",
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/b$k;

    move-object v2, p0

    move-wide v5, p1

    move-wide v3, p3

    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/error/crash/data/local/b$k;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;JJ)V

    const/4 p1, 0x1

    invoke-static {v0, p1, v1, p5}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "id",
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/b$j;

    invoke-direct {v1, p0, p1, p2}, Lcom/moloco/sdk/internal/error/crash/data/local/b$j;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;J)V

    const/4 p1, 0x1

    invoke-static {v0, p1, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/moloco/sdk/internal/error/crash/data/local/c;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 46
    const-string v0, "SELECT * FROM crash_reports ORDER BY created_at_ms ASC"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 47
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object v2

    .line 48
    iget-object v3, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v4, Lcom/moloco/sdk/internal/error/crash/data/local/b$c;

    invoke-direct {v4, p0, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/b$c;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v1, v2, v4, p1}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "count"
        }
    .end annotation

    .line 12
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 13
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->c:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    int-to-long v1, p1

    const/4 p1, 0x1

    .line 15
    invoke-interface {v0, p1, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 16
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 18
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 19
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 22
    iget-object p1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->c:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {p1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-void

    :catchall_0
    move-exception p1

    .line 23
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 24
    iget-object v1, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->c:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 25
    throw p1
.end method

.method public b(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "id",
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/moloco/sdk/internal/error/crash/data/local/c;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    const-string v0, "SELECT * FROM crash_reports WHERE id = ?"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 4
    invoke-virtual {v0, v1, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 5
    invoke-static {}, Landroidx/room/util/DBUtil;->createCancellationSignal()Landroid/os/CancellationSignal;

    move-result-object p1

    .line 6
    iget-object p2, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/b$b;

    invoke-direct {v1, p0, v0}, Lcom/moloco/sdk/internal/error/crash/data/local/b$b;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;Landroidx/room/RoomSQLiteQuery;)V

    const/4 v0, 0x0

    invoke-static {p2, v0, p1, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLandroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public c(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "id",
            "continuation"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/data/local/b;->a:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/moloco/sdk/internal/error/crash/data/local/b$l;

    invoke-direct {v1, p0, p1, p2}, Lcom/moloco/sdk/internal/error/crash/data/local/b$l;-><init>(Lcom/moloco/sdk/internal/error/crash/data/local/b;J)V

    const/4 p1, 0x1

    invoke-static {v0, p1, v1, p3}, Landroidx/room/CoroutinesRoom;->execute(Landroidx/room/RoomDatabase;ZLjava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
