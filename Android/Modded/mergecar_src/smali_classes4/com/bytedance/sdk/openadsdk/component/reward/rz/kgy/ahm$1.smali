.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 162
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 163
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/lang/String;

    move-result-object v1

    .line 164
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->uq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const/4 v4, 0x0

    .line 163
    invoke-static {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;JZ)V

    .line 165
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 167
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->noq(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 168
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;->yo(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/uq;->ahm()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const/4 v2, 0x3

    const/4 v3, -0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy/ct;->kgy(Ljava/lang/String;II)V

    :cond_1
    return-void
.end method
