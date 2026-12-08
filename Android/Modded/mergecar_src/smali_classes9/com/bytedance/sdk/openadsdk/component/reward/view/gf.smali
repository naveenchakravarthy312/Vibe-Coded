.class public Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:Landroid/os/Handler;

.field ct:Z

.field private final fi:Ljava/lang/String;

.field private gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

.field kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private final noq:Landroid/app/Activity;

.field private nu:Z

.field private ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field rz:Z

.field uq:Z

.field private final yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->rz:Z

    .line 50
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->uq:Z

    .line 52
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ct:Z

    .line 56
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 57
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->noq:Landroid/app/Activity;

    .line 58
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 59
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->fi:Ljava/lang/String;

    return-void
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;
    .locals 1

    .line 118
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 119
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->noq:Landroid/app/Activity;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->fi:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public ahm()Landroid/widget/FrameLayout;
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_1

    .line 79
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getVideoFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 80
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->lqi()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->vs()V

    :cond_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 262
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 101
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->uq:Z

    return-void
.end method

.method public at()Z
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ct()Landroid/os/Handler;
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 141
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm:Landroid/os/Handler;

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm:Landroid/os/Handler;

    return-object v0
.end method

.method public fi()V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->at()V

    :cond_0
    return-void
.end method

.method public gf()Z
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 179
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->lqi()Z

    move-result v0

    return v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    return-object v0
.end method

.method public kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 204
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy(ILjava/lang/String;)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 268
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ahm(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public kgy(IZ)V
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 251
    invoke-virtual {v0, p1, p2, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(IZZ)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 3

    .line 63
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ct:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ct:Z

    .line 67
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->fi:Ljava/lang/String;

    invoke-direct {v0, v1, p1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz p2, :cond_1

    .line 69
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getVideoFrameLayout()Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Landroid/widget/FrameLayout;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardFullExpressAdListenerProxy;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/api/reward/PAGRewardFullExpressAdListenerProxy;-><init>(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V

    .line 136
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setExpressVideoListenerProxy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/yo;Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 109
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->ahm(Landroid/view/View;)V

    .line 110
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 111
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setClickListener(Lcom/bytedance/sdk/openadsdk/core/gf/yo;)V

    .line 112
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(Landroid/view/View;)V

    .line 113
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 114
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->setClickCreativeListener(Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 6

    .line 273
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 274
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v2

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v4, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->tp:Z

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ra:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    xor-int/lit8 v5, v1, 0x1

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;ZZ)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->kgy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->rz:Z

    return-void
.end method

.method public kus()V
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-nez v0, :cond_0

    return-void

    .line 221
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->ay()V

    .line 222
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->nu()V

    return-void
.end method

.method public noq()V
    .locals 2

    .line 147
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->nu:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 150
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->nu:Z

    .line 152
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_1

    .line 153
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->twf()V

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->ahm:Landroid/os/Handler;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 156
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public nu()I
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 188
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getDynamicShowType()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ra()Z
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->jpc()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz()Z
    .locals 1

    .line 89
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->rz:Z

    return v0
.end method

.method public twf()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-nez v0, :cond_0

    return-void

    .line 214
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->sx()V

    return-void
.end method

.method public uq()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->uq:Z

    return v0
.end method

.method public vs()V
    .locals 5

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bgd()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xlt()I

    move-result v0

    if-nez v0, :cond_0

    .line 233
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 235
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 236
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->getBackupContainerBackgroundView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_0

    .line 238
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 240
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 241
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 244
    const-string v1, "WuongBCoRcaZRcJJ"

    const/16 v2, 0xf4

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCB6ktTA=="

    const-string v4, "aes6lBG4T9KMRvJFnAOlO0jYJJEGs0XGmUXCSQ=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public yo()V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/rz;->nu()V

    :cond_0
    return-void
.end method
