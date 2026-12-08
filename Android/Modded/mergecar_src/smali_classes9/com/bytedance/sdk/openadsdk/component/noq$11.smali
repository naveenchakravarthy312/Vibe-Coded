.class Lcom/bytedance/sdk/openadsdk/component/noq$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/component/ct/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/noq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/noq;Lcom/bytedance/sdk/openadsdk/component/ct/kgy;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->ahm:Lcom/bytedance/sdk/openadsdk/component/noq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 570
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 571
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 572
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vvg()Z

    move-result v1

    if-nez v1, :cond_2

    .line 573
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->ct()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 574
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/common/um;->kgy()Lcom/bytedance/sdk/openadsdk/common/um;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->rz()Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/common/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V

    return-void

    .line 576
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->ahm:Lcom/bytedance/sdk/openadsdk/component/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/component/noq;->ahm(Lcom/bytedance/sdk/openadsdk/AdSlot;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 579
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->ahm:Lcom/bytedance/sdk/openadsdk/component/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v2

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;)V

    .line 580
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rtt()J

    move-result-wide v0

    .line 581
    const-string v2, "tt_openad"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "material_expiration_time"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->kgy()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v2, v3, v0}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V

    .line 583
    const-string v0, "tt_openad_materialMeta_new"

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/common/ahm;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/common/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$11;->kgy:Lcom/bytedance/sdk/openadsdk/component/ct/kgy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/ct/kgy;->rz()Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/common/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 586
    const-string v1, "Sfsj"

    const/16 v2, 0x24a

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibFw=="

    const-string v4, "b9oMhROTecKOa9N+jRKoLXbvI5QEuXuD2Q=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
