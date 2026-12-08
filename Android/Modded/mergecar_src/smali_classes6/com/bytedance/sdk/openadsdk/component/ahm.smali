.class public Lcom/bytedance/sdk/openadsdk/component/ahm;
.super Lcom/bytedance/sdk/openadsdk/component/rz;
.source "SourceFile"


# instance fields
.field private kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

.field private final twf:Lcom/bytedance/sdk/openadsdk/component/noq/ahm;

.field private vs:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/component/kgy;IZLcom/bytedance/sdk/openadsdk/component/fi/kgy;Lcom/bytedance/sdk/openadsdk/component/noq/ahm;)V
    .locals 0

    .line 41
    invoke-direct/range {p0 .. p7}, Lcom/bytedance/sdk/openadsdk/component/rz;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/component/kgy;IZLcom/bytedance/sdk/openadsdk/component/fi/kgy;)V

    move-object p1, p0

    .line 42
    iput-object p8, p1, Lcom/bytedance/sdk/openadsdk/component/ahm;->twf:Lcom/bytedance/sdk/openadsdk/component/noq/ahm;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/ahm;)V
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->ahm()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;)Lcom/bytedance/sdk/openadsdk/component/gf/ahm;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;Landroid/view/ViewGroup;)V
    .locals 0

    .line 32
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/ahm;Z)Z
    .locals 0

    .line 32
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->vs:Z

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/ahm;)V
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->rz()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 4

    .line 156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/component/fi/kgy;Lcom/bytedance/sdk/openadsdk/component/gf/ahm;)Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    move-result-object v0

    .line 157
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/ahm$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 163
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setClickListener(Lcom/bytedance/sdk/openadsdk/core/gf/yo;)V

    .line 166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/kgy/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/component/fi/kgy;Lcom/bytedance/sdk/openadsdk/component/gf/ahm;)Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    move-result-object v0

    .line 167
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setClickCreativeListener(Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V

    .line 168
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/ahm$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 175
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/ahm$5;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/ahm$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setBackupListener(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V

    return-void
.end method

.method public ct()I
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->getDynamicShowType()I

    move-result v0

    return v0
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/component/gf/ahm;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    return-object v0
.end method

.method public kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public kgy(IZ)V
    .locals 5

    .line 199
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "canSkip="

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "setTime leftTime="

    filled-new-array {v3, v0, v1, v2}, [Ljava/lang/Object;

    .line 200
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/rz;->kgy(IZ)V

    .line 201
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    if-eqz p2, :cond_0

    .line 202
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/component/fi/kgy;->rz()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    long-to-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v1, p1, v2}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setTime(Ljava/lang/CharSequence;IIZ)V

    :cond_0
    return-void
.end method

.method public kgy(JJ)V
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->kgy(JJ)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/ViewGroup;)V
    .locals 11

    .line 51
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/kgy;->rz(Landroid/app/Activity;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 52
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->yo:I

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Landroid/app/Activity;IZ)[F

    move-result-object p1

    goto :goto_0

    .line 55
    :cond_0
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->yo:I

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(ILandroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)[F

    move-result-object p1

    .line 57
    :goto_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;-><init>()V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 58
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;->setCodeId(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;

    move-result-object v1

    const/4 v2, 0x0

    aget v3, p1, v2

    aget v4, p1, v0

    .line 59
    invoke-virtual {v1, v3, v4}, Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;->setExpressViewAcceptedSize(FF)Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/AdSlot$Builder;->build()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v6

    .line 61
    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->twf:Lcom/bytedance/sdk/openadsdk/component/noq/ahm;

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->at:Lcom/bytedance/sdk/openadsdk/component/fi/kgy;

    const-string v7, "open_ad"

    invoke-direct/range {v3 .. v10}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/kgy;Lcom/bytedance/sdk/openadsdk/component/noq/ahm;Lcom/bytedance/sdk/openadsdk/component/fi/kgy;)V

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    .line 62
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v3, v1}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setTopListener(Lcom/bytedance/sdk/openadsdk/component/noq/kgy;)V

    .line 63
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ct:Lcom/bytedance/sdk/openadsdk/component/kgy;

    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setExpressVideoListenerProxy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V

    .line 64
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/ahm$1;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/component/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V

    .line 110
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/ahm$2;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/component/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/ahm;)V

    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->setCallbackRequestListener(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V

    .line 137
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gm(I)V

    .line 139
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/kgy;->rz(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 140
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    aget v2, p1, v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v1

    .line 141
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kgy:Landroid/app/Activity;

    aget p1, p1, v0

    invoke-static {v2, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p1

    .line 142
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x11

    .line 143
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_1

    .line 145
    :cond_1
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {v0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 150
    :goto_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->uq:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-virtual {p1, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public noq()V
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    if-eqz v0, :cond_0

    .line 225
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->sx()V

    :cond_0
    return-void
.end method

.method public rz()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->ay()V

    return-void
.end method

.method public uq()V
    .locals 1

    .line 208
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/component/rz;->uq()V

    .line 209
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/ahm;->kus:Lcom/bytedance/sdk/openadsdk/component/gf/ahm;

    if-eqz v0, :cond_0

    .line 210
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/gf/ahm;->twf()V

    :cond_0
    return-void
.end method
