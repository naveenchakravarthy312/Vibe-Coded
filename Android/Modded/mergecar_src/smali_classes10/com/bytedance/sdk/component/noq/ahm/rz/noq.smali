.class public Lcom/bytedance/sdk/component/noq/ahm/rz/noq;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Lcom/bytedance/sdk/component/noq/twf;

.field private ct:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/noq/rz;",
            ">;"
        }
    .end annotation
.end field

.field private fi:Ljava/util/concurrent/ExecutorService;

.field private gf:Landroid/content/Context;

.field private kgy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/rz;",
            ">;>;"
        }
    .end annotation
.end field

.field private noq:Lcom/bytedance/sdk/component/noq/uq;

.field private volatile rz:Lcom/bytedance/sdk/component/noq/xh;

.field private volatile uq:Lcom/bytedance/sdk/component/noq/um;

.field private yo:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->kgy:Ljava/util/Map;

    .line 53
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ct:Ljava/util/Map;

    .line 60
    invoke-static {p2}, Lcom/bytedance/sdk/component/noq/ahm/rz/yo;->kgy(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/noq/twf;

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->gf:Landroid/content/Context;

    .line 62
    invoke-interface {p2}, Lcom/bytedance/sdk/component/noq/twf;->ct()Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/ahm;)V

    return-void
.end method

.method private nu()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 218
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/noq/ahm/kgy/ahm;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    return-object v0
.end method

.method private ra()Lcom/bytedance/sdk/component/noq/uq;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->rz()Lcom/bytedance/sdk/component/noq/uq;

    move-result-object v0

    if-nez v0, :cond_0

    .line 155
    new-instance v0, Lcom/bytedance/sdk/component/noq/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/noq/kgy/kgy;-><init>()V

    :cond_0
    return-object v0
.end method

.method private uq(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/rz;
    .locals 4

    .line 136
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->uq()Lcom/bytedance/sdk/component/noq/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 141
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/kgy/ahm;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->fi()Ljava/io/File;

    move-result-object v1

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->kgy()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/kgy/ahm;-><init>(Ljava/io/File;J)V

    return-object v0
.end method


# virtual methods
.method public ahm(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/um;
    .locals 3

    if-nez p1, :cond_0

    .line 103
    invoke-static {}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm;->gf()Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object p1

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq:Lcom/bytedance/sdk/component/noq/um;

    if-nez v0, :cond_2

    .line 106
    const-class v0, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/ahm;

    monitor-enter v0

    .line 107
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq:Lcom/bytedance/sdk/component/noq/um;

    if-nez v1, :cond_1

    .line 108
    new-instance v1, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/ahm;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->ahm()I

    move-result v2

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->uq()I

    move-result p1

    invoke-direct {v1, v2, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/ahm;-><init>(II)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq:Lcom/bytedance/sdk/component/noq/um;

    .line 110
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    .line 112
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq:Lcom/bytedance/sdk/component/noq/um;

    return-object p1
.end method

.method public ahm()Z
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->yo()Z

    move-result v0

    return v0
.end method

.method public ct()Lcom/bytedance/sdk/component/noq/uq;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->noq:Lcom/bytedance/sdk/component/noq/uq;

    if-nez v0, :cond_0

    .line 146
    invoke-direct {p0}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ra()Lcom/bytedance/sdk/component/noq/uq;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->noq:Lcom/bytedance/sdk/component/noq/uq;

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->noq:Lcom/bytedance/sdk/component/noq/uq;

    return-object v0
.end method

.method public fi()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->ahm()Lcom/bytedance/sdk/component/noq/sx;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 201
    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/sx;->ahm()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->fi:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 207
    invoke-static {}, Lcom/bytedance/sdk/component/noq/ahm/kgy/ahm;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->fi:Ljava/util/concurrent/ExecutorService;

    .line 209
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->fi:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public gf()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/noq/ahm/rz/rz;",
            ">;>;"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->kgy:Ljava/util/Map;

    return-object v0
.end method

.method public kgy()Landroid/content/Context;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->gf:Landroid/content/Context;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;)Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;
    .locals 8

    .line 227
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->gf()Landroid/widget/ImageView$ScaleType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 229
    sget-object v0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;->kgy:Landroid/widget/ImageView$ScaleType;

    :cond_0
    move-object v4, v0

    .line 232
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->ra()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    if-nez v0, :cond_1

    .line 234
    sget-object v0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;->ahm:Landroid/graphics/Bitmap$Config;

    :cond_1
    move-object v5, v0

    .line 237
    new-instance v1, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->ahm()I

    move-result v2

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->rz()I

    move-result v3

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->uq()I

    move-result v6

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->ct()I

    move-result v7

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;-><init>(IILandroid/widget/ImageView$ScaleType;Landroid/graphics/Bitmap$Config;II)V

    return-object v1
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/rz;
    .locals 1

    .line 131
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm;->kgy(Ljava/io/File;)Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object p1

    .line 132
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/rz;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/xh;
    .locals 4

    if-nez p1, :cond_0

    .line 87
    invoke-static {}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm;->gf()Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object p1

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz:Lcom/bytedance/sdk/component/noq/xh;

    if-nez v0, :cond_2

    .line 90
    const-class v0, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/rz;

    monitor-enter v0

    .line 91
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz:Lcom/bytedance/sdk/component/noq/xh;

    if-nez v1, :cond_1

    .line 92
    new-instance v1, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/rz;

    new-instance v2, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->ahm()I

    move-result v3

    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->rz()I

    move-result p1

    invoke-direct {v2, v3, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/kgy;-><init>(II)V

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm/rz;-><init>(Lcom/bytedance/sdk/component/noq/xh;)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz:Lcom/bytedance/sdk/component/noq/xh;

    .line 94
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    .line 96
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz:Lcom/bytedance/sdk/component/noq/xh;

    return-object p1
.end method

.method public noq()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->ahm()Lcom/bytedance/sdk/component/noq/sx;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 180
    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/sx;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->yo:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 186
    invoke-direct {p0}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->nu()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->yo:Ljava/util/concurrent/ExecutorService;

    .line 188
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->yo:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public rz(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/rz;
    .locals 2

    if-nez p1, :cond_0

    .line 118
    invoke-static {}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy/ahm;->gf()Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object p1

    .line 121
    :cond_0
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/ahm;->fi()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    .line 122
    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ct:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/noq/rz;

    if-nez v1, :cond_1

    .line 124
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/rz;

    move-result-object p1

    .line 125
    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ct:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_1
    return-object v1
.end method

.method public rz()Lcom/bytedance/sdk/component/noq/um;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq:Lcom/bytedance/sdk/component/noq/um;

    return-object v0
.end method

.method public uq()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/bytedance/sdk/component/noq/rz;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ct:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public yo()Lcom/bytedance/sdk/component/noq/gm;
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->ahm:Lcom/bytedance/sdk/component/noq/twf;

    if-eqz v0, :cond_0

    .line 193
    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/twf;->noq()Lcom/bytedance/sdk/component/noq/gm;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
