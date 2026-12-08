.class Lcom/bytedance/sdk/openadsdk/component/noq$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/utils/um$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/bmz;Lcom/bytedance/sdk/openadsdk/component/noq$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/utils/mca;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/component/noq$kgy;

.field final synthetic kgy:I

.field final synthetic noq:Lcom/bytedance/sdk/openadsdk/component/noq;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/core/model/bmz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/noq;ILcom/bytedance/sdk/openadsdk/utils/mca;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/model/bmz;Lcom/bytedance/sdk/openadsdk/component/noq$kgy;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->noq:Lcom/bytedance/sdk/openadsdk/component/noq;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->kgy:I

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ahm:Lcom/bytedance/sdk/openadsdk/utils/mca;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->uq:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ct:Lcom/bytedance/sdk/openadsdk/component/noq$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 4

    .line 525
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ahm:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/utils/mca;->uq()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;JZ)V

    .line 527
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ct:Lcom/bytedance/sdk/openadsdk/component/noq$kgy;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/component/noq$kgy;->kgy()V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V
    .locals 4

    .line 498
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;->ct()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->noq:Lcom/bytedance/sdk/openadsdk/component/noq;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->kgy:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/noq;->ahm(I)V

    .line 504
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ahm:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/utils/mca;->uq()J

    move-result-wide v0

    .line 505
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v3, 0x1

    invoke-static {v2, v0, v1, v3}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;JZ)V

    .line 506
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->uq:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    if-eqz v2, :cond_0

    .line 507
    invoke-virtual {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(J)V

    .line 508
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->uq:Lcom/bytedance/sdk/openadsdk/core/model/bmz;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/bmz;->kgy(I)V

    .line 511
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ct:Lcom/bytedance/sdk/openadsdk/component/noq$kgy;

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/noq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V

    return-void

    .line 514
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ahm:Lcom/bytedance/sdk/openadsdk/utils/mca;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/utils/mca;->uq()J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/uq/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;JZ)V

    .line 516
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/noq$10;->ct:Lcom/bytedance/sdk/openadsdk/component/noq$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/component/noq$kgy;->kgy()V

    return-void
.end method
