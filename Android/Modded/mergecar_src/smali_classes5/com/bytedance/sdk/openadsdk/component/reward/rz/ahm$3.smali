.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->gm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 266
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy()V

    .line 269
    :cond_0
    const-string v0, "BaseManagerBundle"

    const-string v1, "onSendHeartbeat: "

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$ahm;)V
    .locals 2

    .line 274
    const-string v0, "onHeartbeatStatusChanged: "

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseManagerBundle"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    sget-object v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$ahm;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$ahm;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 276
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;Z)Z

    .line 277
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 278
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->ahm()V

    .line 279
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$3;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    :cond_0
    return-void
.end method
