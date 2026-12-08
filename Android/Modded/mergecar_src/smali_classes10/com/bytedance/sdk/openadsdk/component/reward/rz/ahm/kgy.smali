.class public Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Landroid/content/Context;

.field private kgy:Landroid/view/ViewGroup;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field private uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy:Landroid/view/ViewGroup;

    .line 36
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->ahm:Landroid/content/Context;

    .line 37
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->ct()V

    return-void
.end method

.method private ct()V
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->ahm:Landroid/content/Context;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 42
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->ahm:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/widget/yo;->ahm(Landroid/content/Context;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    .line 43
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v2, 0x800035

    .line 45
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 46
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 47
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 48
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    .line 52
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    .line 53
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->fi()I

    move-result v0

    .line 54
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;->kgy(I)V

    .line 55
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;->ahm(I)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public kgy()V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->kgy:Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$kgy;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 88
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    const-string p1, "unify_web_close_backup"

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    return-void
.end method

.method public rz()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;->kgy()V

    :cond_0
    return-void
.end method

.method public uq()V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/kgy;->uq:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ahm;->ahm()V

    :cond_0
    return-void
.end method
