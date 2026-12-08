.class public Lcom/bytedance/sdk/openadsdk/core/gf/fpp;
.super Lcom/bytedance/sdk/component/adexpress/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/sdk/component/adexpress/ahm/kgy<",
        "Lcom/bytedance/sdk/openadsdk/core/gf/kgy;",
        ">;"
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

.field private ct:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

.field kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final noq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

.field private final rz:Landroid/view/View;

.field private uq:Lcom/bytedance/sdk/component/adexpress/ahm/rz;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/bytedance/sdk/component/adexpress/ahm/kgy;-><init>()V

    .line 26
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 29
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->rz:Landroid/view/View;

    .line 30
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->noq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-void
.end method

.method private ahm()V
    .locals 5

    .line 49
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/rz;

    const/16 v1, 0x6b

    if-eqz v0, :cond_4

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->rz:Landroid/view/View;

    check-cast v2, Lcom/bytedance/sdk/openadsdk/core/gf/um;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Lcom/bytedance/sdk/component/adexpress/ahm/rz;->kgy(Landroid/view/ViewGroup;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 58
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->noq:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->noq()V

    .line 59
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->rz:Landroid/view/View;

    const-string v2, "tt_express_backup_fl_tag_26"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    if-eqz v0, :cond_3

    .line 61
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;-><init>()V

    .line 62
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;->getRealWidth()F

    move-result v1

    .line 63
    :goto_0
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;->getRealHeight()F

    move-result v2

    :goto_1
    const/4 v3, 0x1

    .line 64
    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->rz(Z)V

    float-to-double v3, v1

    .line 65
    invoke-virtual {v0, v3, v4}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->kgy(D)V

    float-to-double v1, v2

    .line 66
    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ahm(D)V

    .line 67
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    invoke-interface {v1, v2, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    return-void

    .line 69
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    const-string v2, "backupview is null"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 54
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    const-string v2, "backup false"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/fpp;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm()V

    return-void
.end method


# virtual methods
.method public synthetic ct()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->kgy()Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    move-result-object v0

    return-object v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/core/gf/kgy;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->uq:Lcom/bytedance/sdk/component/adexpress/ahm/rz;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    .line 40
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/gf/fpp$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/fpp$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/fpp;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method
