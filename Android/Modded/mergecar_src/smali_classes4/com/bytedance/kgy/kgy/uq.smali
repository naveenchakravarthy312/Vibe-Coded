.class public Lcom/bytedance/kgy/kgy/uq;
.super Lcom/bytedance/sdk/component/uq/kgy;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/kgy/kgy/gf;


# instance fields
.field private final ahm:Ljava/lang/String;

.field private final kgy:Landroid/content/Context;

.field private final rz:Z

.field private final uq:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;",
            "Lcom/bytedance/kgy/kgy/fi<",
            "+",
            "Lcom/bytedance/kgy/kgy;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/kgy/kgy/ahm;Lcom/bytedance/kgy/rz$ct;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/uq/kgy;-><init>(Landroid/content/Context;)V

    .line 22
    iput-object p1, p0, Lcom/bytedance/kgy/kgy/uq;->kgy:Landroid/content/Context;

    .line 23
    invoke-virtual {p3}, Lcom/bytedance/kgy/rz$ct;->uq()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/kgy/kgy/rz;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/kgy/kgy/uq;->ahm:Ljava/lang/String;

    .line 24
    invoke-virtual {p3}, Lcom/bytedance/kgy/rz$ct;->yo()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/kgy/kgy/uq;->rz:Z

    .line 25
    invoke-virtual {p2}, Lcom/bytedance/kgy/kgy/ahm;->ahm()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/kgy/kgy/uq;->uq:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private rz(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4

    .line 86
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/uq;->uq:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/kgy/kgy/fi;

    .line 87
    invoke-virtual {v1}, Lcom/bytedance/kgy/kgy/fi;->fi()Ljava/lang/String;

    move-result-object v1

    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ALTER TABLE "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ADD COLUMN cypher_type INTEGER DEFAULT 0;"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method protected ahm()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/uq;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method protected ahm(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/uq;->uq:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, v0}, Lcom/bytedance/kgy/kgy/rz;->kgy(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/concurrent/ConcurrentHashMap;)V

    return-void
.end method

.method protected ct()Z
    .locals 1

    .line 65
    iget-boolean v0, p0, Lcom/bytedance/kgy/kgy/uq;->rz:Z

    return v0
.end method

.method public getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/bytedance/kgy/kgy/uq;->yo()Landroid/database/sqlite/SQLiteOpenHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method public getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/bytedance/kgy/kgy/uq;->yo()Landroid/database/sqlite/SQLiteOpenHelper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    return-object v0
.end method

.method protected kgy()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, "AppLoggerDBOpenHelperV2"

    return-object v0
.end method

.method protected kgy(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 70
    invoke-static {p1}, Lcom/bytedance/kgy/kgy/rz;->kgy(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method protected kgy(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const/4 p3, 0x2

    if-ge p2, p3, :cond_0

    .line 81
    invoke-direct {p0, p1}, Lcom/bytedance/kgy/kgy/uq;->rz(Landroid/database/sqlite/SQLiteDatabase;)V

    :cond_0
    return-void
.end method

.method protected rz()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/uq;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method protected uq()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method
