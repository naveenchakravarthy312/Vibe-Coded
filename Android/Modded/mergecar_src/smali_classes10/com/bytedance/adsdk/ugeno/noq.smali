.class public Lcom/bytedance/adsdk/ugeno/noq;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile kgy:Lcom/bytedance/adsdk/ugeno/noq;


# instance fields
.field private ahm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/core/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private ct:Lcom/bytedance/adsdk/ugeno/kgy;

.field private fi:Lcom/bytedance/adsdk/ugeno/core/kgy/kgy;

.field private noq:Lcom/bytedance/adsdk/ugeno/uq/kgy;

.field private rz:Lcom/bytedance/adsdk/ugeno/core/rz;

.field private uq:Lcom/bytedance/adsdk/ugeno/ahm;

.field private yo:Lcom/bytedance/adsdk/ugeno/core/ahm/uq;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kgy()Lcom/bytedance/adsdk/ugeno/noq;
    .locals 2

    .line 41
    sget-object v0, Lcom/bytedance/adsdk/ugeno/noq;->kgy:Lcom/bytedance/adsdk/ugeno/noq;

    if-nez v0, :cond_1

    .line 42
    const-class v0, Lcom/bytedance/adsdk/ugeno/noq;

    monitor-enter v0

    .line 43
    :try_start_0
    sget-object v1, Lcom/bytedance/adsdk/ugeno/noq;->kgy:Lcom/bytedance/adsdk/ugeno/noq;

    if-nez v1, :cond_0

    .line 44
    new-instance v1, Lcom/bytedance/adsdk/ugeno/noq;

    invoke-direct {v1}, Lcom/bytedance/adsdk/ugeno/noq;-><init>()V

    sput-object v1, Lcom/bytedance/adsdk/ugeno/noq;->kgy:Lcom/bytedance/adsdk/ugeno/noq;

    .line 46
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 48
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/adsdk/ugeno/noq;->kgy:Lcom/bytedance/adsdk/ugeno/noq;

    return-object v0
.end method

.method private yo()V
    .locals 2

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->ahm:Ljava/util/List;

    .line 76
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/noq;->rz:Lcom/bytedance/adsdk/ugeno/core/rz;

    if-eqz v1, :cond_0

    .line 77
    invoke-interface {v1}, Lcom/bytedance/adsdk/ugeno/core/rz;->kgy()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->ahm:Ljava/util/List;

    invoke-static {v0}, Lcom/bytedance/adsdk/ugeno/core/uq;->kgy(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ugeno/ahm;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->uq:Lcom/bytedance/adsdk/ugeno/ahm;

    return-object v0
.end method

.method public ct()Lcom/bytedance/adsdk/ugeno/core/ahm/uq;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->yo:Lcom/bytedance/adsdk/ugeno/core/ahm/uq;

    return-object v0
.end method

.method public kgy(Landroid/content/Context;Lcom/bytedance/adsdk/ugeno/core/rz;Lcom/bytedance/adsdk/ugeno/ahm;)V
    .locals 0

    .line 63
    iput-object p2, p0, Lcom/bytedance/adsdk/ugeno/noq;->rz:Lcom/bytedance/adsdk/ugeno/core/rz;

    .line 64
    iput-object p3, p0, Lcom/bytedance/adsdk/ugeno/noq;->uq:Lcom/bytedance/adsdk/ugeno/ahm;

    .line 65
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/noq;->yo()V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ct/gf;)V
    .locals 2

    .line 122
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ct/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/ct/kgy;-><init>()V

    .line 123
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/kgy;->kgy()Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p1, :cond_0

    .line 125
    invoke-interface {p1}, Lcom/bytedance/adsdk/ugeno/ct/gf;->kgy()Ljava/util/List;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 127
    :cond_0
    invoke-static {v1}, Lcom/bytedance/adsdk/ugeno/ct/nu;->kgy(Ljava/util/List;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ct/rz;)V
    .locals 2

    .line 131
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ct/noq;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/ct/noq;-><init>()V

    .line 132
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ct/noq;->kgy()Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p1, :cond_0

    .line 134
    invoke-interface {p1}, Lcom/bytedance/adsdk/ugeno/ct/rz;->kgy()Ljava/util/List;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 136
    :cond_0
    invoke-static {v1}, Lcom/bytedance/adsdk/ugeno/ct/uq;->kgy(Ljava/util/List;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/kgy;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/noq;->ct:Lcom/bytedance/adsdk/ugeno/kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/uq/kgy;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/noq;->noq:Lcom/bytedance/adsdk/ugeno/uq/kgy;

    return-void
.end method

.method public noq()Lcom/bytedance/adsdk/ugeno/core/kgy/kgy;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->fi:Lcom/bytedance/adsdk/ugeno/core/kgy/kgy;

    return-object v0
.end method

.method public rz()Lcom/bytedance/adsdk/ugeno/uq/kgy;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->noq:Lcom/bytedance/adsdk/ugeno/uq/kgy;

    return-object v0
.end method

.method public uq()Lcom/bytedance/adsdk/ugeno/kgy;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/noq;->ct:Lcom/bytedance/adsdk/ugeno/kgy;

    return-object v0
.end method
