.class public Lcom/bytedance/sdk/component/yo/kgy/yo;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static at:Lcom/bytedance/sdk/component/yo/kgy/yo;

.field private static volatile gf:Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;


# instance fields
.field private volatile ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private volatile ct:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private volatile fi:Lcom/bytedance/sdk/component/yo/kgy/ct;

.field private volatile kgy:Landroid/content/Context;

.field private kus:J

.field private volatile noq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private volatile nu:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;",
            ">;"
        }
    .end annotation
.end field

.field private volatile ra:Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;

.field private volatile rz:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private final twf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile uq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

.field private volatile yo:Lcom/bytedance/sdk/component/yo/kgy/kgy/ct;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static declared-synchronized noq()Lcom/bytedance/sdk/component/yo/kgy/yo;
    .locals 2

    const-class v0, Lcom/bytedance/sdk/component/yo/kgy/yo;

    monitor-enter v0

    .line 102
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/component/yo/kgy/yo;->at:Lcom/bytedance/sdk/component/yo/kgy/yo;

    if-nez v1, :cond_0

    .line 103
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/yo;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/yo/kgy/yo;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/component/yo/kgy/yo;->at:Lcom/bytedance/sdk/component/yo/kgy/yo;

    .line 105
    :cond_0
    sget-object v1, Lcom/bytedance/sdk/component/yo/kgy/yo;->at:Lcom/bytedance/sdk/component/yo/kgy/yo;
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

.method public static uq()Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;
    .locals 2

    .line 65
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf:Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;

    if-nez v0, :cond_1

    .line 66
    const-class v0, Lcom/bytedance/sdk/component/yo/kgy/yo;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf:Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;

    if-nez v1, :cond_0

    .line 68
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/ct/ahm;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/yo/kgy/ct/ahm;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf:Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;

    .line 70
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 72
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/yo;->gf:Lcom/bytedance/sdk/component/yo/kgy/ct/kgy;

    return-object v0
.end method


# virtual methods
.method public ahm()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->nu:Ljava/util/Map;

    return-object v0
.end method

.method public ahm(Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-void
.end method

.method public at()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->rz:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-object v0
.end method

.method public ct()Landroid/content/Context;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->kgy:Landroid/content/Context;

    return-object v0
.end method

.method public ct(Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ct:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-void
.end method

.method public dg()J
    .locals 4

    .line 235
    iget-wide v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->kus:J

    const-wide/32 v2, 0x5265c00

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public fi()V
    .locals 1

    .line 119
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->ahm()V

    return-void
.end method

.method public gf()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-object v0
.end method

.method public kgy(J)V
    .locals 0

    .line 231
    iput-wide p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->kus:J

    return-void
.end method

.method public kgy(Landroid/content/Context;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->kgy:Landroid/content/Context;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ra:Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/ct;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->fi:Lcom/bytedance/sdk/component/yo/kgy/ct;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/kgy/ct;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->yo:Lcom/bytedance/sdk/component/yo/kgy/kgy/ct;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 141
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->kgy(J)V

    .line 142
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;->uq()B

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;I)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Ljava/util/List;ZLjava/util/Map;ILjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 157
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/noq/kgy;->kgy()Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;->kgy(Ljava/lang/String;Ljava/util/List;ZLjava/util/Map;ILjava/lang/String;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Z)V
    .locals 1

    .line 147
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/noq/kgy;->kgy()Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;->kgy(Ljava/lang/String;Z)V

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public kgy()Z
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public kus()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ct:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-object v0
.end method

.method public nu()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ahm:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-object v0
.end method

.method public ra()V
    .locals 1

    .line 132
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/ahm/uq;->rz()V

    return-void
.end method

.method public rz()Lcom/bytedance/sdk/component/yo/kgy/kgy/ct;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->yo:Lcom/bytedance/sdk/component/yo/kgy/kgy/ct;

    return-object v0
.end method

.method public rz(Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->rz:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-void
.end method

.method public twf()Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->uq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-object v0
.end method

.method public uq(Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->uq:Lcom/bytedance/sdk/component/yo/kgy/uq/ahm/kgy;

    return-void
.end method

.method public vs()Lcom/bytedance/sdk/component/yo/kgy/ct;
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->fi:Lcom/bytedance/sdk/component/yo/kgy/ct;

    return-object v0
.end method

.method public yo()Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/yo;->ra:Lcom/bytedance/sdk/component/yo/kgy/ahm/rz;

    return-object v0
.end method
