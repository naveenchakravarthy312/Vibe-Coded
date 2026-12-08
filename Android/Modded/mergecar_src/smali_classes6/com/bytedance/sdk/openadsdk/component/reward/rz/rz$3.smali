.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;->sx()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:J

.field final synthetic kgy:Z

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;ZJ)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->kgy:Z

    iput-wide p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->ahm:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 4

    .line 202
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->kgy:Z

    if-eqz v0, :cond_0

    .line 203
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 213
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->ahm:J

    sub-long/2addr v0, v2

    .line 214
    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$2;

    invoke-direct {v2, p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;J)V

    const-string v0, "start_activity_action"

    const/4 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/Throwable;)V
    .locals 3

    .line 233
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->rz:Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz;->noq:Ljava/lang/String;

    const-string v1, "activity_start_fail"

    const-string v2, "show_ad_fail"

    invoke-static {p1, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/ra;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;->kgy:Z

    if-eqz p1, :cond_0

    .line 236
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$3;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/rz$3;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    :cond_0
    return-void
.end method
