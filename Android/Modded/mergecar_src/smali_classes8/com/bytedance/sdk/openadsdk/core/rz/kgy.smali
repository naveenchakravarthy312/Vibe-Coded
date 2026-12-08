.class public Lcom/bytedance/sdk/openadsdk/core/rz/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/rz/kgy$kgy;
    }
.end annotation


# instance fields
.field protected ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field private at:Lcom/bytedance/sdk/openadsdk/core/rz/yo;

.field private ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

.field private final dg:I

.field private final fi:Z

.field private fpp:J

.field private gf:Z

.field protected kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

.field private kus:Z

.field private final noq:Landroid/content/Context;

.field private nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field private ra:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private rz:Ljava/lang/String;

.field private final twf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final um:Landroid/view/View$OnAttachStateChangeListener;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private final vs:I

.field private xh:I

.field private yo:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/rz/yo;Z)V
    .locals 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const-string v0, "banner_ad"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 75
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    .line 81
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 82
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kus:Z

    const/4 v0, 0x1

    .line 83
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->vs:I

    .line 84
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->dg:I

    const/4 v0, -0x1

    .line 85
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->xh:I

    .line 235
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->um:Landroid/view/View$OnAttachStateChangeListener;

    .line 88
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    .line 89
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 90
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 91
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->at:Lcom/bytedance/sdk/openadsdk/core/rz/yo;

    .line 92
    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kus:Z

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;)V

    .line 94
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fi:Z

    .line 95
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->gf:Z

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 6

    .line 566
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 570
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_1

    .line 571
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 572
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    .line 573
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v2

    invoke-static {v0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 575
    const-string v0, "Ses9mhGoSMOzQthKuBitLQ=="

    const/16 v1, 0x23f

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v3, "ee8jmwauSNOPR/ZZ"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 576
    const-string v0, "PAGBannerAdImpl"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method private ahm(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 6

    if-eqz p1, :cond_0

    .line 552
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    return-void

    .line 554
    :cond_0
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz p1, :cond_1

    .line 555
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    .line 556
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    .line 557
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;

    move-result-object v1

    invoke-static {p1, p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 560
    const-string p2, "Ses9mhGoXs6OTthKqh6jPUjNJZQNu2zDoU7kVYMG"

    const/16 v0, 0x230

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v2, "ee8jmwauSNOPR/ZZ"

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 561
    const-string p2, "PAGBannerAdImpl"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private at()V
    .locals 3

    .line 649
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kgy(J)V

    .line 650
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->ct()V

    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kus:Z

    return p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->twf:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;I)I
    .locals 0

    .line 66
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->xh:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    return-object p0
.end method

.method private kgy(Landroid/view/ViewGroup;)Lcom/bytedance/sdk/openadsdk/core/fi;
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 585
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 586
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 587
    instance-of v3, v2, Lcom/bytedance/sdk/openadsdk/core/fi;

    if-eqz v3, :cond_1

    .line 588
    check-cast v2, Lcom/bytedance/sdk/openadsdk/core/fi;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 591
    const-string v1, "XecjkSaxedOZfN5Ymw=="

    const/16 v2, 0x24f

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v4, "ee8jmwauSNOPR/ZZ"

    invoke-static {p1, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_2
    return-object v0
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;
    .locals 1

    .line 229
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 230
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;)V
    .locals 2

    .line 123
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 124
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kus:Z

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    .line 125
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->um:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    goto :goto_0

    .line 127
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kus:Z

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    .line 128
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->um:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 130
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$1;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setCallbackRequestListener(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V

    return-void
.end method

.method private kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V
    .locals 5

    .line 197
    const-string v0, "VOAenQyrT9KO"

    const-string v1, "ee8jmwauSNOPR/ZZ"

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v3

    invoke-virtual {v3, p4, p5}, Lcom/bytedance/sdk/openadsdk/core/ra;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    iput-wide p4, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    .line 200
    :try_start_0
    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4}, Lorg/json/JSONObject;-><init>()V

    if-eqz p2, :cond_0

    .line 202
    const-string p5, "dynamic_show_type"

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v3

    invoke-virtual {p4, p5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 203
    invoke-virtual {p2, p4, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    :cond_0
    if-eqz p1, :cond_1

    .line 206
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 208
    :try_start_1
    const-string p5, "width"

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p2, p5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 209
    const-string p5, "height"

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {p2, p5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 210
    const-string p5, "alpha"

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {p2, p5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p5

    const/16 v3, 0xd3

    .line 211
    :try_start_2
    invoke-static {p5, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 213
    :goto_0
    const-string p5, "root_view"

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 215
    :cond_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    const/4 p5, 0x0

    invoke-static {p3, p2, p4, p5}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 216
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    const/16 p4, 0xd9

    .line 217
    invoke-static {p2, v2, v1, v0, p4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 218
    const-string p2, "PAGBannerAdImpl"

    const-string p4, "onShowFun json error"

    invoke-static {p2, p4}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    :goto_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    if-eqz p2, :cond_2

    .line 221
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result p4

    invoke-interface {p2, p1, p4}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onAdShow(Landroid/view/View;I)V

    .line 223
    :cond_2
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iwd()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 224
    invoke-static {p3, p1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/view/View;)V

    :cond_3
    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 9

    if-eqz p1, :cond_6

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 269
    :cond_0
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 270
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ra:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 271
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 272
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ft;->kgy()Ljava/lang/String;

    move-result-object v5

    .line 273
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu()Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

    move-result-object v6

    .line 274
    invoke-virtual {p1, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setClosedListenerKey(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p1, v6}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setBannerClickClosedListener(Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    .line 277
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;

    invoke-direct {v0, p0, p1, v5}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setBackupListener(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V

    .line 304
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fi:Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v0, :cond_2

    .line 305
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Landroid/view/ViewGroup;)Lcom/bytedance/sdk/openadsdk/core/fi;

    move-result-object v0

    if-nez v0, :cond_1

    .line 307
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->at:Lcom/bytedance/sdk/openadsdk/core/rz/yo;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/rz/yo;->kgy()Z

    move-result v2

    invoke-direct {v0, v1, p1, v2}, Lcom/bytedance/sdk/openadsdk/core/fi;-><init>(Landroid/content/Context;Landroid/view/View;Z)V

    .line 308
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->addView(Landroid/view/View;)V

    .line 310
    :cond_1
    invoke-virtual {v0, v7}, Lcom/bytedance/sdk/openadsdk/core/fi;->setAdType(I)V

    .line 312
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;

    move-object v2, p0

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/fi;->setCallback(Lcom/bytedance/sdk/openadsdk/core/fi$kgy;)V

    move-object p1, v0

    move-object p2, v2

    move-object v0, v3

    goto :goto_0

    :cond_2
    move-object v2, p0

    move-object v4, p1

    move-object v3, p2

    .line 344
    iget-object p1, v2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->at:Lcom/bytedance/sdk/openadsdk/core/rz/yo;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/yo;->kgy()Z

    move-result p1

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$5;

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    move-object p2, v2

    move-object v0, v3

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object v5, v1

    move-object v1, v4

    move v4, p1

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/ViewGroup;ZIZLcom/bytedance/sdk/openadsdk/utils/dta$ahm;Ljava/util/List;)V

    move-object v4, v1

    move-object p1, v8

    :goto_0
    if-eqz v4, :cond_3

    .line 383
    invoke-static {v4}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v8

    :cond_3
    if-nez v8, :cond_4

    .line 386
    iget-object v8, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    .line 390
    :cond_4
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-direct {v1, v8, v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 391
    invoke-virtual {v1, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->ahm(Landroid/view/View;)V

    .line 392
    invoke-virtual {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    .line 393
    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ra:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 394
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 402
    invoke-virtual {v4, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setClickListener(Lcom/bytedance/sdk/openadsdk/core/gf/yo;)V

    .line 404
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    iget-object v5, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    invoke-direct {v1, v2, v0, v5, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 405
    invoke-virtual {v1, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(Landroid/view/View;)V

    .line 406
    invoke-virtual {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    .line 407
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$7;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$7;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 415
    iget-object v0, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->nu:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    instance-of v2, v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    if-eqz v2, :cond_5

    .line 416
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/xh;->getVideoController()Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 419
    :cond_5
    iget-object v0, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ra:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 420
    invoke-virtual {v4, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setClickCreativeListener(Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V

    .line 421
    iget-boolean v0, p2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fi:Z

    if-nez v0, :cond_7

    .line 422
    invoke-virtual {p1, v7}, Lcom/bytedance/sdk/openadsdk/core/fi;->setNeedCheckingShow(Z)V

    return-void

    :cond_6
    :goto_1
    move-object p2, p0

    :cond_7
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V
    .locals 0

    .line 66
    invoke-direct/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method private kgy(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 4

    .line 170
    const-string v0, "banner_ad"

    if-eqz p1, :cond_1

    .line 171
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wy()Z

    move-result v1

    if-nez v1, :cond_0

    .line 172
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yo(Z)V

    .line 173
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eb()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    .line 175
    :cond_0
    const-string v1, "Get focus, start timing"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    goto :goto_0

    .line 177
    :cond_1
    const-string v1, "Lose focus, stop timing"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 179
    :goto_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$kgy;

    invoke-direct {v0, p1, p2, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$kgy;-><init>(ZLcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    const/16 p1, 0xa

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->ahm(Lcom/bytedance/sdk/component/gf/ahm/rz;I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->gf:Z

    return p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ra:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    return-object p0
.end method

.method private nu()Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;
    .locals 1

    .line 432
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$8;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$8;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V

    return-object v0
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->rz:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Landroid/content/Context;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    return-object p0
.end method

.method private ra()V
    .locals 0

    .line 183
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->at()V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)I
    .locals 0

    .line 66
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->xh:I

    return p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->gf:Z

    return p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ra()V

    return-void
.end method


# virtual methods
.method public ahm()Z
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    return v0
.end method

.method public ct()V
    .locals 2

    .line 193
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    return-void
.end method

.method public fi()V
    .locals 2

    .line 636
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    if-eqz v1, :cond_0

    .line 637
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->ahm()V

    :cond_0
    return-void
.end method

.method public gf()V
    .locals 2

    .line 643
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    if-eqz v1, :cond_0

    .line 644
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->kgy()V

    :cond_0
    return-void
.end method

.method public kgy()Landroid/view/View;
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 118
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 119
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    return-object v0
.end method

.method public kgy(I)V
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    if-eqz v0, :cond_0

    .line 101
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setCurrentIndex(I)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdInteractionCallback;)V
    .locals 1

    .line 106
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/fi;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/fi;-><init>(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdInteractionListener;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    .line 107
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdInteractionListener;)V
    .locals 1

    .line 111
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/fi;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/fi;-><init>(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdInteractionListener;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct:Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    .line 112
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V
    .locals 6

    .line 620
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 621
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fpp:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 622
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fpp:J

    .line 623
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    if-eqz v1, :cond_0

    .line 624
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$9;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V

    invoke-virtual {v0, v1, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public noq()V
    .locals 1

    const/4 v0, 0x1

    .line 599
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->xh:I

    .line 600
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->uq()V

    return-void
.end method

.method public rz()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    if-eqz v1, :cond_0

    .line 161
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/rz/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/rz;->getVideoModel()Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public uq()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    const-wide/16 v0, 0x0

    .line 189
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo:J

    return-void
.end method

.method public yo()V
    .locals 5

    .line 604
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    if-eqz v0, :cond_0

    .line 607
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->noq()V

    .line 608
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->um:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/uq;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 609
    const-string v1, "X+s+gRGzcA=="

    const/16 v2, 0x261

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v4, "ee8jmwauSNOPR/ZZ"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
