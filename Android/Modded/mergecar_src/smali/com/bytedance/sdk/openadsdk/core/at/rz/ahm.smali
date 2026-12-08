.class public Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm$kgy;
    }
.end annotation


# instance fields
.field private ahm:Landroid/content/Context;

.field private final ct:Z

.field private kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->ahm:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 26
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->ct:Z

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    if-eqz v0, :cond_0

    .line 59
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->ahm()V

    :cond_0
    return-void
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    return-object v0
.end method

.method public kgy(I)V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;

    if-eqz v1, :cond_0

    .line 46
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ct()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm()Lcom/bytedance/sdk/openadsdk/twf/ahm;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 48
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm()Lcom/bytedance/sdk/openadsdk/twf/ahm;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/twf/ahm;->kgy(I)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;)V
    .locals 1

    .line 38
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;

    .line 39
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    if-eqz v0, :cond_0

    .line 40
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V
    .locals 3

    .line 30
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->ahm:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->ct:Z

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm$kgy;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    if-eqz v0, :cond_0

    .line 32
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->kgy()V

    .line 33
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    :cond_0
    return-void
.end method

.method public rz()Landroid/view/View;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    if-eqz v0, :cond_0

    .line 65
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->uq()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public uq()V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;

    if-eqz v0, :cond_0

    .line 72
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;->rz()V

    :cond_0
    return-void
.end method
