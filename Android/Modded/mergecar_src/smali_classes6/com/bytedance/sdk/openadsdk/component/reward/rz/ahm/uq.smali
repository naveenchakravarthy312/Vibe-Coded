.class public Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

.field private ct:Ljava/lang/String;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

.field private final noq:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private rz:Landroid/app/Activity;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private yo:J


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v0, 0x0

    .line 36
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    .line 40
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    .line 41
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->rz:Landroid/app/Activity;

    .line 42
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 43
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ct:Ljava/lang/String;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method private kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ct:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 108
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

    if-eqz p1, :cond_0

    .line 109
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;->ahm()V

    :cond_0
    return-void
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    return-wide v0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)V
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 67
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->rz:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    .line 69
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->rz:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 72
    :cond_2
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;Lorg/json/JSONObject;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public kgy(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V
    .locals 0

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 141
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wy()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 142
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yo(Z)V

    .line 143
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eb()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(ZLcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 6

    .line 122
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 125
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 127
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    .line 128
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->ct:Ljava/lang/String;

    invoke-static {p1, v0, v1, p2}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 129
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    return-void

    .line 131
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->yo:J

    return-void
.end method

.method public kgy()Z
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/uq;->noq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method
