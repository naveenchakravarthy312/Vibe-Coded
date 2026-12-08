.class public Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

.field private ct:Ljava/io/File;

.field private kgy:Landroid/content/Context;

.field private final noq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private volatile rz:Z

.field private uq:Ljava/io/File;

.field private volatile yo:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->rz:Z

    const/4 v1, 0x0

    .line 41
    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    .line 42
    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    .line 47
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    .line 48
    iput-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->yo:Z

    .line 52
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy:Landroid/content/Context;

    .line 53
    iput-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 54
    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/ahm;->ahm(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    .line 55
    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/ahm;->rz(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    return-void
.end method

.method static synthetic ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)Ljava/io/File;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    return-void
.end method

.method private ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 3

    .line 303
    const-class v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    monitor-enter v0

    .line 304
    :try_start_0
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v2, :cond_0

    .line 306
    invoke-interface {v2, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    goto :goto_0

    .line 309
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private ahm()Z
    .locals 7

    .line 127
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->twf()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 131
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq()I

    move-result v0

    int-to-long v5, v0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_1

    return v1

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq()I

    move-result v0

    int-to-long v5, v0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method private ct()V
    .locals 5

    .line 327
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 329
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error renaming file "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for completion!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    .line 331
    const-string v1, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5O1kmNAq89Se0o2xOubMuPS9M="

    const-string v2, "aessmQ+lX86ET9htnhSsJ1rq"

    const-string v3, "XvYoliCzZNeMT8NYiA=="

    const/16 v4, 0x14b

    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 333
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    :goto_0
    return-void
.end method

.method static synthetic ct(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq()V

    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;Ljava/io/Closeable;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy(Ljava/io/Closeable;)V

    return-void
.end method

.method private kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 3

    .line 283
    const-class v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    monitor-enter v0

    .line 284
    :try_start_0
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v2, :cond_0

    .line 286
    invoke-interface {v2, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    goto :goto_0

    .line 289
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 3

    .line 293
    const-class v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    monitor-enter v0

    .line 294
    :try_start_0
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v2, :cond_0

    .line 296
    invoke-interface {v2, p1, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V

    goto :goto_0

    .line 299
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method private kgy(Ljava/io/Closeable;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 264
    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 265
    const-string v0, "WOIihgY="

    const/16 v1, 0x109

    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5O1kmNAq89Se0o2xOubMuPS9M="

    const-string v3, "aessmQ+lX86ET9htnhSsJ1rq"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private rz()V
    .locals 11

    .line 142
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 143
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu;->rz()Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    goto :goto_0

    .line 145
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    const-string v1, "v_preload"

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;-><init>(Ljava/lang/String;)V

    .line 148
    :goto_0
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fpp()I

    move-result v1

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v1

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 149
    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->sx()I

    move-result v2

    int-to-long v2, v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ahm(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v1

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 150
    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gm()I

    move-result v2

    int-to-long v2, v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    .line 151
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    .line 152
    new-instance v1, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;-><init>()V

    .line 153
    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 154
    iget-object v4, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->noq()I

    move-result v4

    .line 155
    iget-object v5, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->twf()Z

    move-result v5

    .line 157
    iget-object v6, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v6}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq()I

    move-result v6

    if-lez v6, :cond_2

    int-to-long v7, v6

    .line 159
    iget-object v9, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v9}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->at()J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-ltz v7, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v4, v6

    .line 166
    :cond_2
    :goto_1
    const-string v6, "videoPreload"

    invoke-virtual {v1, v6}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v6

    const/4 v7, 0x6

    invoke-virtual {v6, v7}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(I)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    .line 168
    const-string v6, "-"

    const-string v7, "bytes="

    const-string v8, "RANGE"

    if-eqz v5, :cond_3

    .line 169
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v8, v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    iget-object v5, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 170
    invoke-virtual {v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    .line 171
    invoke-virtual {v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    .line 172
    invoke-virtual {v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/at;

    goto :goto_2

    .line 174
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v8, v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    iget-object v5, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    .line 175
    invoke-virtual {v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    .line 176
    invoke-virtual {v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;

    move-result-object v4

    .line 177
    invoke-virtual {v4}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/at;

    .line 180
    :goto_2
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ahm/kgy/at$kgy;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/at;

    move-result-object v1

    .line 181
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/ahm;

    move-result-object v0

    .line 182
    new-instance v1, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$2;

    invoke-direct {v1, p0, v2, v3}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$2;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;J)V

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/rz;)V

    return-void
.end method

.method static synthetic rz(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)Z
    .locals 0

    .line 33
    iget-boolean p0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->rz:Z

    return p0
.end method

.method private uq()V
    .locals 5

    .line 315
    :try_start_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 316
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->uq:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 317
    const-string v1, "WOIolBGfaMSIT/FUgBQ="

    const/16 v2, 0x13d

    const-string v3, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5O1kmNAq89Se0o2xOubMuPS9M="

    const-string v4, "aessmQ+lX86ET9htnhSsJ1rq"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic uq(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ct()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    return-object v0
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;)V
    .locals 11

    .line 66
    iget-boolean v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->yo:Z

    if-eqz v0, :cond_0

    .line 67
    const-class v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    monitor-enter v0

    .line 68
    :try_start_0
    iget-object v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->noq:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy;->gf()Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm()Z

    move-result p1

    if-nez p1, :cond_2

    .line 78
    :try_start_1
    new-instance p1, Ljava/io/File;

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 80
    new-instance v2, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$1;

    invoke-direct {v2, p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$1;-><init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)V

    invoke-virtual {p1, v2}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 87
    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v2

    .line 88
    array-length v3, p1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, p1, v4

    .line 89
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v7}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 93
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v5, v7, v9

    if-lez v5, :cond_1

    .line 95
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ft()Ljava/io/File;

    move-result-object p1

    .line 97
    invoke-static {v6, p1}, Lcom/bytedance/sdk/component/utils/yo;->kgy(Ljava/io/File;Ljava/io/File;)Z

    move-result v2

    .line 98
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "find local cache "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", copy to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ", copyResult="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_2

    .line 100
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {p1, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 107
    const-string v2, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOYBrhgxs5O1kmNAq89Se0o2xOubMuPS9M="

    const-string v3, "aessmQ+lX86ET9htnhSsJ1rq"

    const-string v4, "XvYolhaobPeST/tSjRWJLnXhObAbtXrT"

    const/16 v5, 0x6b

    invoke-static {p1, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 108
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 112
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 114
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {p1, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi(I)V

    .line 115
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    const/16 v0, 0xc8

    invoke-direct {p0, p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    .line 116
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-static {p1}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    return-void

    .line 119
    :cond_3
    iput-boolean v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->yo:Z

    .line 120
    iget-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi(I)V

    .line 122
    invoke-direct {p0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->rz()V

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 279
    iput-boolean p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->rz:Z

    return-void
.end method
