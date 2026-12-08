.class final Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:Landroid/os/Handler;

.field private static kgy:Landroid/os/HandlerThread;


# instance fields
.field private final at:Ljava/lang/Runnable;

.field private ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

.field private volatile fi:Z

.field private gf:J

.field private noq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

.field private volatile nu:I

.field private volatile ra:I

.field private final rz:Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

.field private uq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

.field private final yo:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm;)V
    .locals 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->uq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 49
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 50
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->noq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 51
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->yo:Ljava/lang/Object;

    .line 58
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct$1;

    invoke-direct {v0, p0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct$1;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->at:Ljava/lang/Runnable;

    .line 91
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

    invoke-direct {v0, p1}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm;)V

    iput-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->rz:Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->gf:J

    return-wide v0
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->uq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    return-object p1
.end method

.method static synthetic ct(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->rz:Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

    return-object p0
.end method

.method private static declared-synchronized fi()Landroid/os/Handler;
    .locals 4

    const-class v0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->kgy:Landroid/os/HandlerThread;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ugen-particle-physics"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 36
    sput-object v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->kgy:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 37
    new-instance v1, Landroid/os/Handler;

    sget-object v2, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->kgy:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ahm:Landroid/os/Handler;

    .line 39
    :cond_0
    sget-object v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ahm:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static synthetic fi(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;J)J
    .locals 0

    .line 26
    iput-wide p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->gf:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi:Z

    return p0
.end method

.method static synthetic noq(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->uq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ra:I

    return p0
.end method

.method static synthetic uq(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->nu:I

    return p0
.end method

.method static synthetic yo()Landroid/os/Handler;
    .locals 1

    .line 26
    invoke-static {}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method static synthetic yo(Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;)Ljava/lang/Object;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->yo:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method ahm()Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->rz:Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;->ahm()Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm;

    move-result-object v0

    return-object v0
.end method

.method ct()V
    .locals 2

    const/4 v0, 0x0

    .line 135
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi:Z

    .line 136
    invoke-static {}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->at:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method kgy()Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;
    .locals 3

    .line 104
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->yo:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->noq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 109
    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    iput-object v2, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->noq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 110
    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 111
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v1

    .line 112
    monitor-exit v0

    throw v1
.end method

.method kgy(II)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ra:I

    .line 96
    iput p2, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->nu:I

    return-void
.end method

.method noq()V
    .locals 2

    .line 140
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct()V

    .line 141
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->yo:Ljava/lang/Object;

    monitor-enter v0

    .line 142
    :try_start_0
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v1}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->uq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 143
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v1}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->ct:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 144
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    invoke-direct {v1}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;-><init>()V

    iput-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->noq:Lcom/bytedance/adsdk/ugeno/ahm/ahm/noq;

    .line 145
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method rz()[Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->rz:Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/uq;->kgy()[Lcom/bytedance/adsdk/ugeno/ahm/ahm/ahm$uq;

    move-result-object v0

    return-object v0
.end method

.method uq()V
    .locals 2

    .line 128
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 129
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi:Z

    const-wide/16 v0, 0x0

    .line 130
    iput-wide v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->gf:J

    .line 131
    invoke-static {}, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->fi()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/ahm/ct;->at:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
