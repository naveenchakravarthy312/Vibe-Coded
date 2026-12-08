.class public Lcom/bytedance/sdk/openadsdk/core/dg;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/dg$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private final at:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private ct:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private fi:J

.field private final gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

.field private final noq:Ljava/lang/String;

.field private nu:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

.field private final ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

.field private final rz:Landroid/content/Context;

.field private twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

.field private final uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

.field private yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;)V
    .locals 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    .line 75
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    .line 78
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->at:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 85
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    .line 86
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 87
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    .line 88
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    .line 89
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    .line 91
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result p2

    const/4 p3, 0x4

    if-ne p2, p3, :cond_0

    .line 92
    invoke-static {p1, p4}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    :cond_0
    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private ahm(Landroid/view/ViewGroup;)V
    .locals 6

    .line 424
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/dg$6;

    invoke-direct {v4, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;Landroid/view/ViewGroup;)V

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x5

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/ViewGroup;ZIZLcom/bytedance/sdk/openadsdk/utils/dta$ahm;Ljava/util/List;)V

    return-void
.end method

.method private ahm(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;",
            ")V"
        }
    .end annotation

    .line 136
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    .line 137
    new-instance p5, Lcom/bytedance/sdk/openadsdk/core/dg$kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {p5, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/uq/yo;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, p5}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 138
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    const/4 p1, 0x0

    .line 139
    invoke-direct {p0, p3, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    if-eqz p2, :cond_2

    .line 141
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Landroid/view/View;

    if-eqz p5, :cond_0

    const v0, 0x1f000042

    .line 143
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p5, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    if-eqz p4, :cond_2

    .line 147
    invoke-interface {p4, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 150
    :cond_2
    invoke-direct {p0, p4, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    return-void
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object v0

    .line 337
    instance-of v1, p1, Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    if-eqz v1, :cond_0

    instance-of v1, p2, Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    if-eqz v1, :cond_0

    .line 338
    move-object v1, p1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setClickListener(Lcom/bytedance/sdk/openadsdk/core/gf/yo;)V

    .line 339
    move-object v1, p2

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setClickCreativeListener(Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V

    .line 341
    :cond_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/dg$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/dg$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setJsbLandingPageOpenListener(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)V

    .line 351
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 352
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 356
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz v0, :cond_3

    .line 357
    invoke-virtual {v0, p2}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    .line 358
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;)V

    :cond_3
    return-void
.end method

.method private ct(Landroid/view/ViewGroup;)Lcom/bytedance/sdk/openadsdk/core/fi;
    .locals 3

    const/4 v0, 0x0

    .line 568
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 569
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 570
    instance-of v2, v1, Lcom/bytedance/sdk/openadsdk/core/fi;

    if-eqz v2, :cond_0

    .line 571
    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/fi;

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private ct()V
    .locals 6

    .line 477
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 478
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    .line 479
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {v0, v1, v4, v5}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 480
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    :cond_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    return-object p0
.end method

.method private kgy(Landroid/view/ViewGroup;)V
    .locals 7

    .line 240
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    .line 241
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "click_scence"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 246
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    .line 249
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    .line 253
    :cond_1
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    .line 254
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v2, v1, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    goto :goto_1

    .line 256
    :cond_2
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v2, v1, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    .line 258
    :goto_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->ahm(Landroid/view/View;)V

    .line 259
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->nu:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 260
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 261
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    .line 262
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Ljava/util/Map;)V

    .line 263
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/dg$1;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/dg$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 273
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v1

    if-ne v1, v3, :cond_3

    .line 274
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    goto :goto_2

    .line 276
    :cond_3
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    .line 278
    :goto_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->ahm(Landroid/view/View;)V

    .line 279
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->nu:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 280
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 281
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    .line 282
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Ljava/util/Map;)V

    .line 283
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/dg$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/dg$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    return-void
.end method

.method private kgy(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 4

    .line 485
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->at:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 488
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->at:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 489
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    if-eqz v0, :cond_2

    .line 490
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 492
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sx()V

    .line 494
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy/rz;->kgy(Z)V

    .line 496
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;)F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    .line 497
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    .line 498
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->uq(Landroid/view/ViewGroup;)V

    .line 499
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    if-eqz p1, :cond_3

    .line 500
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    invoke-interface {p1, v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    .line 502
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->iwd()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 503
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/view/View;)V

    .line 505
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 507
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object p1

    if-eqz p1, :cond_5

    const-wide/16 v0, 0x0

    .line 509
    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->kgy(J)V

    :cond_5
    :goto_0
    return-void
.end method

.method private kgy(Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/fi;Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lcom/bytedance/sdk/openadsdk/core/fi;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-nez v1, :cond_0

    goto :goto_0

    .line 305
    :cond_0
    invoke-virtual {p2, p3, v0}, Lcom/bytedance/sdk/openadsdk/core/fi;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    .line 306
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {p2, p4, p3}, Lcom/bytedance/sdk/openadsdk/core/fi;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    .line 307
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-direct {p0, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    .line 308
    invoke-direct {p0, p2, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/fi;Landroid/view/ViewGroup;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 313
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-nez v1, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    invoke-direct {p0, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    .line 317
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-direct {p0, p3, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V

    .line 318
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    .line 319
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 328
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    return-void

    .line 330
    :cond_0
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V
    .locals 2

    .line 363
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uq(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 364
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 365
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 368
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz v0, :cond_3

    .line 369
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    return-void

    .line 372
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 373
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object p1

    .line 374
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/dg$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/dg$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;)V

    .line 387
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 390
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    .line 391
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;)V

    :cond_3
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/dg;Landroid/view/ViewGroup;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->rz(Landroid/view/ViewGroup;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/dg;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/dg;ZLandroid/view/ViewGroup;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(ZLandroid/view/ViewGroup;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/fi;Landroid/view/ViewGroup;)V
    .locals 1

    .line 400
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/dg$5;

    invoke-direct {v0, p0, p2}, Lcom/bytedance/sdk/openadsdk/core/dg$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/dg;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/fi;->setCallback(Lcom/bytedance/sdk/openadsdk/core/fi$kgy;)V

    return-void
.end method

.method private kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/ahm/rz;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz;",
            ")V"
        }
    .end annotation

    .line 157
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/twf;->ahm(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 158
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 160
    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    invoke-virtual {v0, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private kgy(ZLandroid/view/ViewGroup;)V
    .locals 6

    if-eqz p1, :cond_0

    .line 456
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wy()Z

    move-result v0

    if-nez v0, :cond_0

    .line 457
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yo(Z)V

    .line 458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->eb()Lcom/bytedance/sdk/openadsdk/utils/mca;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/utils/mca;)V

    :cond_0
    if-nez p1, :cond_1

    .line 460
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 462
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    sub-long/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    .line 463
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;)F

    move-result p2

    invoke-virtual {v0, v4, v5, p2}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    .line 464
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {p1, p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 465
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    return-void

    .line 467
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;)F

    move-result p2

    invoke-virtual {p1, v0, v1, p2}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    .line 468
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->fi:J

    return-void
.end method

.method private rz(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)Lcom/bytedance/sdk/openadsdk/core/fi;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;",
            ")",
            "Lcom/bytedance/sdk/openadsdk/core/fi;"
        }
    .end annotation

    .line 172
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    .line 173
    new-instance p5, Lcom/bytedance/sdk/openadsdk/core/dg$kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {p5, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/uq/yo;Landroid/view/ViewGroup;)V

    invoke-virtual {p1, p5}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 174
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    .line 177
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/dg;->ct(Landroid/view/ViewGroup;)Lcom/bytedance/sdk/openadsdk/core/fi;

    move-result-object p5

    if-nez p5, :cond_0

    .line 179
    new-instance p5, Lcom/bytedance/sdk/openadsdk/core/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-direct {p5, v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/fi;-><init>(Landroid/content/Context;Landroid/view/View;Z)V

    .line 180
    invoke-virtual {p1, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 182
    :cond_0
    invoke-virtual {p5}, Lcom/bytedance/sdk/openadsdk/core/fi;->kgy()V

    .line 183
    invoke-virtual {p5, p3}, Lcom/bytedance/sdk/openadsdk/core/fi;->setRefClickViews(Ljava/util/List;)V

    if-eqz p2, :cond_3

    .line 185
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/View;

    if-eqz p3, :cond_1

    const v0, 0x1f000042

    .line 187
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p3, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    if-eqz p4, :cond_3

    .line 191
    invoke-interface {p4, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 194
    :cond_3
    invoke-virtual {p5, p4}, Lcom/bytedance/sdk/openadsdk/core/fi;->setRefCreativeViews(Ljava/util/List;)V

    return-object p5
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/dg;)Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    return-object p0
.end method

.method private rz(Landroid/view/ViewGroup;)V
    .locals 3

    .line 473
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;)F

    move-result p1

    invoke-virtual {v0, v1, v2, p1}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    return-void
.end method

.method private uq(Landroid/view/ViewGroup;)V
    .locals 13

    .line 518
    const-string v0, "Ses9mhGoWs+PXQ=="

    const-string v1, "cuA5kBG9atOJRdlwjR+hL178"

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0="

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 519
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "alpha"

    const-string v6, "height"

    const-string v7, "width"

    if-eqz v4, :cond_2

    .line 520
    :try_start_1
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 521
    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ct:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    if-eqz v9, :cond_0

    .line 523
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    .line 525
    :try_start_2
    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v11

    invoke-virtual {v10, v7, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 526
    invoke-virtual {v9}, Landroid/view/View;->getHeight()I

    move-result v11

    invoke-virtual {v10, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 527
    invoke-virtual {v9}, Landroid/view/View;->getAlpha()F

    move-result v9

    float-to-double v11, v9

    invoke-virtual {v10, v5, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v9

    const/16 v11, 0x210

    .line 528
    :try_start_3
    invoke-static {v9, v2, v1, v0, v11}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 530
    :goto_1
    invoke-virtual {v4, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 533
    :cond_1
    const-string v8, "image_view"

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    if-eqz p1, :cond_3

    .line 536
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    .line 538
    :try_start_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v8

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 539
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v8

    invoke-virtual {v4, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 540
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getAlpha()F

    move-result p1

    float-to-double v8, p1

    invoke-virtual {v4, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    const/16 v5, 0x21d

    .line 541
    :try_start_5
    invoke-static {p1, v2, v1, v0, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 543
    :goto_2
    const-string p1, "root_view"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 545
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->fi()Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 547
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    .line 549
    :try_start_6
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-static {v5, v8}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float/2addr v5, v8

    float-to-double v9, v5

    invoke-virtual {v4, v7, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 550
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->rz:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGMediaView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    invoke-static {v5, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v8

    float-to-double v7, p1

    invoke-virtual {v4, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p1

    const/16 v5, 0x227

    .line 551
    :try_start_7
    invoke-static {p1, v2, v1, v0, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 553
    :goto_3
    const-string p1, "media_view"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 555
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->ra:Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/kgy;->ahm()Lcom/bytedance/sdk/openadsdk/core/gf/um;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 556
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v4, :cond_5

    .line 557
    const-string v5, "dynamic_show_type"

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v4

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 558
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    .line 560
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->noq:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1, v4, v3, v5}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 561
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/16 v3, 0x232

    .line 562
    invoke-static {p1, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 563
    const-string v0, "InteractionManager"

    const-string v1, "onShowFun json error"

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/dg;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/dg;->ct()V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    if-eqz v0, :cond_0

    .line 104
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->onAdClicked()V

    :cond_0
    return-void
.end method

.method public kgy()Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->gf:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object v0
.end method

.method public kgy(Landroid/view/View;I)V
    .locals 0

    .line 97
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    if-eqz p1, :cond_0

    .line 98
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->onAdClicked()V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;",
            ")V"
        }
    .end annotation

    .line 124
    invoke-direct/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/core/dg;->ahm(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;)V

    move-object p2, p1

    move-object p1, p0

    .line 126
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Landroid/view/ViewGroup;)V

    .line 128
    invoke-direct {p0, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/dg;->kgy(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V
    .locals 1

    .line 199
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->nu:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 200
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    if-eqz v0, :cond_0

    .line 201
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    :cond_1
    return-void
.end method

.method public rz()V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->uq:Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;

    if-eqz v1, :cond_0

    .line 210
    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    :cond_0
    return-void
.end method

.method public uq()V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/dg;->yo:Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;

    if-eqz v0, :cond_0

    .line 216
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/noq;->kgy()V

    :cond_0
    return-void
.end method
