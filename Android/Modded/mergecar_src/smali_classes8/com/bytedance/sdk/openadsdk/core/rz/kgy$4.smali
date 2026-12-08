.class Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/fi$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic rz:Ljava/lang/String;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->rz:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 9

    .line 332
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fi(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 333
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->rz:Ljava/lang/String;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    .line 335
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->getCurView()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 337
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->getCurView()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu()V

    .line 338
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->getCurView()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sx()V

    .line 339
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setIsShow(Z)V

    :cond_1
    return-void
.end method

.method public kgy(Z)V
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->ct:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method
