.class public Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;
.super Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;
    }
.end annotation


# instance fields
.field private dta:Z

.field private final ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field private gbb:J

.field private final gg:Ljava/lang/Runnable;

.field private jc:Z

.field private final lb:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz$ahm;

.field protected mw:Z

.field private sm:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

.field private final tp:I

.field protected vrj:J

.field private wl:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 7

    .line 459
    invoke-direct {p0, p1, p3, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/view/ViewGroup;)V

    const-wide/16 v0, 0x0

    .line 71
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl:J

    .line 72
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb:J

    const/4 p2, 0x0

    .line 74
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta:Z

    .line 77
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vrj:J

    .line 79
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw:Z

    .line 80
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lb:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 82
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$1;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz$ahm;

    .line 597
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    .line 460
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

    .line 461
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->tp:I

    .line 462
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mx()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    if-eqz p2, :cond_1

    .line 463
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-nez p2, :cond_0

    .line 464
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    .line 466
    :cond_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p2, p4, p3}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 470
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/vs/uq;

    invoke-direct {v2, p1}, Lcom/bytedance/sdk/openadsdk/vs/uq;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x11

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v3, 0x1

    move-object v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    iput-object v0, v6, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    .line 473
    iget-object p1, v6, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/kgy;)V

    return-void
.end method

.method static synthetic aan(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic ac(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic af(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method private ahm(FF)V
    .locals 11

    .line 792
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeVideoSize start.......slot="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 793
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->jc()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v5, p0

    goto/16 :goto_5

    .line 798
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;)[I

    move-result-object v0

    .line 800
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    .line 802
    :goto_0
    aget v4, v0, v2

    int-to-float v6, v4

    .line 803
    aget v0, v0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    int-to-float v7, v0

    if-eqz v1, :cond_3

    cmpl-float v0, p1, p2

    if-lez v0, :cond_2

    const/4 v10, 0x1

    move-object v5, p0

    move v8, p1

    move v9, p2

    .line 810
    :try_start_1
    invoke-direct/range {v5 .. v10}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(FFFFZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v5, p0

    goto/16 :goto_7

    :cond_2
    move v8, p1

    move v9, p2

    goto :goto_1

    :cond_3
    move v8, p1

    move v9, p2

    cmpg-float p1, v8, v9

    if-gez p1, :cond_4

    const/4 v10, 0x0

    move-object v5, p0

    .line 817
    :try_start_2
    invoke-direct/range {v5 .. v10}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(FFFFZ)V

    return-void

    :catchall_1
    move-exception v0

    goto/16 :goto_6

    :cond_4
    :goto_1
    move-object v5, p0

    div-float p1, v8, v9

    div-float p2, v6, v7

    const/high16 v0, 0x41800000    # 16.0f

    const/high16 v4, 0x41100000    # 9.0f

    if-eqz v1, :cond_5

    const/high16 v1, 0x3f100000    # 0.5625f

    cmpg-float p2, p2, v1

    if-gez p2, :cond_6

    cmpl-float p1, p1, v1

    if-nez p1, :cond_6

    mul-float p1, v7, v4

    div-float/2addr p1, v0

    move v2, v3

    move p2, v7

    goto :goto_2

    :cond_5
    const v1, 0x3fe38e39

    cmpl-float p2, p2, v1

    if-lez p2, :cond_6

    cmpl-float p1, p1, v1

    if-nez p1, :cond_6

    mul-float p1, v6, v4

    div-float p2, p1, v0

    move v2, v3

    move p1, v6

    goto :goto_2

    :cond_6
    move p1, v8

    move p2, v9

    :goto_2
    if-nez v2, :cond_7

    goto :goto_3

    :cond_7
    move v6, p1

    move v7, p2

    .line 857
    :goto_3
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int p2, v6

    float-to-int v0, v7

    invoke-direct {p1, p2, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    .line 858
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 860
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 861
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    instance-of v1, v1, Landroid/view/TextureView;

    if-eqz v1, :cond_8

    .line 862
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    check-cast v1, Landroid/view/TextureView;

    invoke-virtual {v1, p1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 863
    :cond_8
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    instance-of v1, v1, Landroid/view/SurfaceView;

    if-eqz v1, :cond_9

    .line 864
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceView;

    invoke-virtual {v1, p1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 869
    :cond_9
    :goto_4
    iget-object p1, v5, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 871
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 872
    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 873
    iget-object p2, v5, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_a
    :goto_5
    return-void

    :catchall_2
    move-exception v0

    move-object v5, p0

    :goto_6
    move-object p1, v0

    .line 877
    :goto_7
    const-string p2, "Ves6tgu9Z8CFfN5ZiR6TIUHr"

    const/16 v0, 0x36d

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v2, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 878
    iget-object p2, v5, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    const-string v0, "changeSize error"

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private ahm(JJ)V
    .locals 8

    .line 995
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uq(J)V

    .line 996
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    .line 997
    iput-wide p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    .line 998
    invoke-static {p1, p2, p3, p4}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v7

    .line 999
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;JJI)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;FF)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(FF)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;JJ)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(JJ)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lqi:Z

    return p1
.end method

.method static synthetic al(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic any(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic at(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/Runnable;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic ax(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    return-wide v0
.end method

.method static synthetic ay(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic be(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    return-wide v0
.end method

.method static synthetic bgd(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic bmz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic cc(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ce(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->tp()V

    return-void
.end method

.method static synthetic dg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic dpp(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic dr(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic dta(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private dta()V
    .locals 5

    .line 613
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;->noq:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 617
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->tp:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_1
    const/16 v0, 0x1388

    goto :goto_1

    .line 615
    :cond_2
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gg()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    .line 619
    :goto_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 620
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Lcom/bytedance/sdk/component/utils/ft;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic ebs(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic em(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic eq(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic fpp(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V
    .locals 0

    .line 65
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe()V

    return-void
.end method

.method static synthetic fpz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ft(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ftg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic fv(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic fxy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic gbb(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private gbb()V
    .locals 2

    .line 575
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->bmz()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->rz(I)V

    .line 576
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 577
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl:J

    .line 579
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(I)V

    .line 580
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(I)V

    .line 581
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic gc(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic gg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic gm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic ib(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic idg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ikw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ioy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic jc(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method private jc()Z
    .locals 4

    .line 778
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 779
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ib()Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object v0

    if-eqz v0, :cond_0

    :goto_0
    move v0, v2

    goto :goto_1

    :cond_0
    move v0, v1

    goto :goto_1

    .line 781
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 784
    :goto_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v3, :cond_3

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xlt()I

    move-result v0

    if-ne v0, v2, :cond_2

    goto :goto_2

    :cond_2
    return v1

    :cond_3
    :goto_2
    return v2
.end method

.method static synthetic jpc(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic jvt(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic jw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    return-wide v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;J)J
    .locals 0

    .line 65
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lb:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private kgy(FF)V
    .locals 4

    .line 748
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto :goto_1

    .line 751
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 752
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v0, v2

    div-float v3, p1, v3

    int-to-float v1, v1

    mul-float/2addr v2, v1

    div-float v2, p2, v2

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_1

    div-float p2, v1, p2

    mul-float v0, p1, p2

    goto :goto_0

    :cond_1
    div-float p1, v0, p1

    mul-float v1, p2, p1

    .line 763
    :goto_0
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int p2, v0

    float-to-int v0, v1

    invoke-direct {p1, p2, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0xd

    .line 764
    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 766
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    instance-of p2, p2, Landroid/view/TextureView;

    if-eqz p2, :cond_2

    .line 767
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    check-cast p2, Landroid/view/TextureView;

    invoke-virtual {p2, p1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 768
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    instance-of p2, p2, Landroid/view/SurfaceView;

    if-eqz p2, :cond_3

    .line 769
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    check-cast p2, Landroid/view/SurfaceView;

    invoke-virtual {p2, p1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    .line 771
    const-string p2, "WOYsmwS5X86ET9huhQulG07+PZoRqEDJlE/FXI8FqSdV"

    const/16 v0, 0x303

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v2, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 772
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    const-string v0, "changeVideoSizeSupportInteraction error"

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private kgy(FFFFZ)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p3, v0

    if-lez v1, :cond_0

    cmpg-float v1, p4, v0

    if-gtz v1, :cond_1

    .line 911
    :cond_0
    :try_start_0
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result p3

    int-to-float p3, p3

    .line 912
    iget-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p4

    invoke-virtual {p4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result p4

    int-to-float p4, p4

    :cond_1
    cmpg-float v1, p4, v0

    if-lez v1, :cond_8

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_2

    goto/16 :goto_2

    :cond_2
    if-eqz p5, :cond_4

    cmpg-float p2, p3, p4

    if-gez p2, :cond_3

    goto/16 :goto_2

    :cond_3
    mul-float/2addr p4, p1

    div-float/2addr p4, p3

    .line 930
    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int p1, p1

    float-to-int p3, p4

    invoke-direct {p2, p1, p3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    goto :goto_0

    :cond_4
    cmpl-float p1, p3, p4

    if-lez p1, :cond_5

    goto :goto_2

    :cond_5
    mul-float/2addr p3, p2

    div-float/2addr p3, p4

    .line 941
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int p3, p3

    float-to-int p2, p2

    invoke-direct {p1, p3, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    move-object p2, p1

    :goto_0
    const/16 p1, 0xd

    .line 943
    invoke-virtual {p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 945
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 946
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p1

    instance-of p1, p1, Landroid/view/TextureView;

    if-eqz p1, :cond_6

    .line 947
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p1

    check-cast p1, Landroid/view/TextureView;

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 948
    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p1

    instance-of p1, p1, Landroid/view/SurfaceView;

    if-eqz p1, :cond_7

    .line 949
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p1

    check-cast p1, Landroid/view/SurfaceView;

    invoke-virtual {p1, p2}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 952
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 953
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/sdk/component/adexpress/uq/ahm;->kgy(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_8

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getHeight()I

    move-result p3

    if-lez p3, :cond_8

    if-eqz p1, :cond_8

    .line 955
    iget p3, p2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput p3, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 956
    iget p2, p2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 957
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    :goto_2
    return-void

    :catchall_0
    move-exception p1

    .line 961
    const-string p2, "U+EjhwqmaNOJRdlynielK0/nLpQPimDDhUXkVJYUgSxa/jmQEQ=="

    const/16 p3, 0x3c1

    const-string p4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string p5, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {p1, p4, p5, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;FF)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz(FF)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;JJ)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(JJ)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Lcom/bytedance/sdk/openadsdk/uq/yo;)V
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lqi:Z

    return p1
.end method

.method static synthetic ko(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic kt(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic kus(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic lb(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method private lb()Z
    .locals 2

    .line 739
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lqi(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic mca(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    return-wide v0
.end method

.method static synthetic mh(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic muf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic mv(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic mw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    return-wide v0
.end method

.method static synthetic naw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic owk(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic oyj(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic pft(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic pm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl()V

    return-void
.end method

.method static synthetic pxt(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic qdr(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic qi(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic qjb(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sm:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    return-object p0
.end method

.method static synthetic rlc(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method private rz(FF)V
    .locals 9

    .line 887
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-nez v0, :cond_0

    goto :goto_1

    .line 890
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v8, v2

    goto :goto_0

    :cond_1
    move v8, v1

    .line 891
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;)[I

    move-result-object v0

    .line 892
    aget v1, v0, v1

    int-to-float v4, v1

    .line 893
    aget v0, v0, v2

    int-to-float v5, v0

    move-object v3, p0

    move v6, p1

    move v7, p2

    .line 895
    invoke-direct/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(FFFFZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 897
    const-string p2, "VOIptgu9Z8CFfN5ZiR6TIUHr"

    const/16 v0, 0x381

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v2, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;FF)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(FF)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;Z)Z
    .locals 0

    .line 65
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lqi:Z

    return p1
.end method

.method static synthetic sa(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic sm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic sx(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic ti(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic tp(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method private tp()V
    .locals 8

    .line 624
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-nez v0, :cond_0

    return-void

    .line 627
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 628
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm()V

    .line 629
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb:J

    .line 631
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 632
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta:Z

    .line 633
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(JJ)V

    .line 634
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ra:J

    .line 635
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 638
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    if-eqz v0, :cond_2

    .line 639
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb:J

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    iget-wide v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    invoke-static {v4, v5, v6, v7}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v4

    invoke-interface {v0, v2, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JI)V

    .line 642
    :cond_2
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kus:Z

    return-void
.end method

.method static synthetic twf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic uf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic uh(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic um(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic uxe(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic vf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta()V

    return-void
.end method

.method static synthetic vg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic vrj(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)J
    .locals 2

    .line 65
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb:J

    return-wide v0
.end method

.method static synthetic vs(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic vw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic vz(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic wbb(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method static synthetic wl(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/component/utils/ft;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    return-object p0
.end method

.method private wl()V
    .locals 2

    .line 400
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    .line 401
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->gm()I

    move-result v1

    iput v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;->ct:I

    .line 403
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vg()V

    .line 405
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 406
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lb:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 407
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ftg:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/uq/yo;)V

    return-void
.end method

.method static synthetic wn(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic wy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    return-object p0
.end method

.method static synthetic wzd(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic xh(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic xhh(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dg:Z

    return p0
.end method

.method static synthetic xkh(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Z
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->lb()Z

    move-result p0

    return p0
.end method

.method static synthetic xlt(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic xrn(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic xts(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    return-object p0
.end method

.method static synthetic xxq(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic yjf(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic yu(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ft:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-object p0
.end method

.method static synthetic ywg(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/noq;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    return-object p0
.end method

.method static synthetic yx(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic zjw(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    return-object p0
.end method

.method static synthetic znm(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public ct()V
    .locals 0

    .line 735
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uq()V

    return-void
.end method

.method protected dg()V
    .locals 0

    return-void
.end method

.method public fpz()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public ftg()V
    .locals 2

    .line 1046
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_0

    .line 1047
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(I)V

    :cond_0
    return-void
.end method

.method public kgy()V
    .locals 1

    .line 1095
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_0

    .line 1096
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl()V

    .line 1097
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->gf()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/View;)V
    .locals 2

    .line 969
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-nez p1, :cond_0

    goto :goto_0

    .line 972
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->noq()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    .line 973
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm()V

    .line 974
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    .line 975
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq()V

    return-void

    .line 977
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->yo()Z

    move-result p1

    if-nez p1, :cond_3

    .line 978
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_2

    .line 979
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(Landroid/view/ViewGroup;)V

    .line 981
    :cond_2
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ct(J)V

    .line 982
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_4

    .line 983
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p2, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    return-void

    .line 986
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz()V

    .line 987
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz p1, :cond_4

    .line 988
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1, p2, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(ZZ)V

    :cond_4
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;)V
    .locals 0

    .line 1059
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sm:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$kgy;

    return-void
.end method

.method protected kgy(ZFF)V
    .locals 3

    .line 419
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "landingPageChangeVideoSize start......."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 420
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->jc()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 425
    :cond_0
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    float-to-int v0, p2

    float-to-int v1, p3

    invoke-direct {p1, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xd

    .line 426
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 427
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 428
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    instance-of v0, v0, Landroid/view/TextureView;

    if-eqz v0, :cond_1

    .line 429
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 430
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    instance-of v0, v0, Landroid/view/SurfaceView;

    if-eqz v0, :cond_2

    .line 431
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    invoke-virtual {v0, p1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 433
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 434
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    if-lez v1, :cond_5

    .line 435
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p2

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, p3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    if-eqz v0, :cond_5

    mul-float/2addr p2, v1

    float-to-int p2, p2

    .line 437
    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    mul-float/2addr p3, v1

    float-to-int p2, p3

    .line 438
    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 439
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    instance-of p2, p2, Landroid/view/TextureView;

    if-eqz p2, :cond_3

    .line 440
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    check-cast p2, Landroid/view/TextureView;

    invoke-virtual {p2, p1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 441
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    instance-of p2, p2, Landroid/view/SurfaceView;

    if-eqz p2, :cond_4

    .line 442
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object p2

    check-cast p2, Landroid/view/SurfaceView;

    invoke-virtual {p2, p1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    iget p2, p2, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;->noq:I

    const/4 p3, 0x4

    if-ne p2, p3, :cond_5

    .line 445
    iget p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 446
    iget p1, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 447
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    :goto_2
    return-void

    :catchall_0
    move-exception p1

    .line 453
    const-string p2, "V+8jkQqybveBTdJ+hBCuL17YJJEGs1rOmk8="

    const/16 p3, 0x1c5

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v1, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {p1, v0, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 454
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->kgy:Ljava/lang/String;

    const-string p3, "changeSize error"

    invoke-static {p2, p3, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public kgy(ZI)V
    .locals 0

    .line 727
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uq()V

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z
    .locals 8

    .line 478
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)Z

    .line 482
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 487
    :cond_0
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    .line 488
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 493
    :cond_1
    const-string v0, "player_force_raw_url"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ahm(Z)V

    .line 494
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V

    .line 495
    invoke-virtual {p1, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->uq(I)V

    .line 496
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->dg()Ljava/lang/String;

    move-result-object v0

    const-string v3, "http"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mw:Z

    .line 498
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_9

    .line 500
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ioy:Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/kgy/ahm;->noq:I

    if-ne v0, v2, :cond_3

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ydm()I

    move-result v0

    goto :goto_1

    .line 503
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kvd()I

    move-result v0

    .line 506
    :goto_1
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    if-eqz v3, :cond_7

    .line 508
    :try_start_0
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result v3

    const/4 v4, 0x7

    if-eq v3, v4, :cond_5

    const/16 v4, 0x8

    if-ne v3, v4, :cond_4

    goto :goto_3

    :cond_4
    const/4 v4, 0x3

    if-ne v3, v4, :cond_7

    .line 535
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    const/4 v4, 0x2

    invoke-static {v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/View;I)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 536
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    sget-object v6, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v5, v4, v6}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    goto :goto_2

    .line 511
    :cond_5
    :goto_3
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    const-class v4, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    invoke-static {v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 513
    sget v4, Lcom/bytedance/sdk/openadsdk/utils/xh;->kus:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 514
    sget v5, Lcom/bytedance/sdk/openadsdk/utils/xh;->uur:I

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 515
    sget v6, Lcom/bytedance/sdk/openadsdk/utils/xh;->tv:I

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 516
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    sget-object v7, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v6, v5, v7}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    .line 517
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    sget-object v6, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v5, v4, v6}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    .line 518
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    sget-object v5, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v4, v3, v5}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    .line 521
    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->jc:Z

    if-eqz v3, :cond_6

    .line 522
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    const-class v4, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    invoke-static {v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/View;Ljava/lang/Class;)Landroid/view/View;

    move-result-object v3

    .line 523
    instance-of v4, v3, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    if-eqz v4, :cond_6

    .line 524
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/kgy;->getMarkView()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v3

    sget-object v5, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v4, v3, v5}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V

    .line 530
    :cond_6
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-static {v3, v2}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/View;I)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 531
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    sget-object v6, Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v5, v4, v6}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(Landroid/view/View;Lcom/iab/omid/library/bytedance2/adsession/FriendlyObstructionPurpose;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v3

    .line 539
    const-string v4, "S+IsjDW1bcKPf8VR"

    const/16 v5, 0x21b

    const-string v6, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v7, "ee8+kDW1bcKPadhTmAOvJFfrPw=="

    invoke-static {v3, v6, v7, v4, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 545
    :cond_7
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-lez v0, :cond_8

    move v1, v2

    :cond_8
    int-to-float v0, v0

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v0, v4

    invoke-virtual {v3, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(ZF)V

    .line 547
    :cond_9
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vg()V

    .line 549
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-lez v0, :cond_a

    .line 550
    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ra()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    .line 551
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ra:J

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ra:J

    .line 553
    :cond_a
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->uxe:J

    cmp-long v0, v0, v5

    if-nez v0, :cond_b

    .line 554
    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    .line 556
    :cond_b
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_c

    .line 557
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 558
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo()V

    .line 559
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->fi()I

    move-result v1

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->gf()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(II)V

    .line 561
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fpz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz(Landroid/view/ViewGroup;)V

    .line 563
    :cond_c
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-direct {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;-><init>()V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    .line 564
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz$ahm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy$kgy;)V

    .line 565
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->um()V

    .line 566
    iput-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb:J

    .line 567
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gbb()V

    return v2
.end method

.method public mca()V
    .locals 2

    .line 1041
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_0

    .line 1042
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->kgy(I)V

    :cond_0
    return-void
.end method

.method public muf()V
    .locals 3

    .line 411
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz$ahm;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz$ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;II)V

    return-void
.end method

.method public mw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;
    .locals 1

    .line 1016
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 1017
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public noq(Z)V
    .locals 0

    .line 1063
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->jc:Z

    return-void
.end method

.method public rz()V
    .locals 5

    .line 647
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v0, :cond_0

    .line 648
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy()V

    .line 649
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vs()V

    .line 650
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um()V

    .line 652
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->twf:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "resumeVideo:  mIsSurfaceValid = "

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    .line 653
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-eqz v0, :cond_4

    .line 654
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->yo()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 655
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->twf:Z

    if-eqz v0, :cond_2

    .line 656
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ay()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 657
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->ahm(I)V

    .line 658
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->um()J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dg:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(ZJZ)V

    goto :goto_0

    .line 660
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sx()V

    goto :goto_0

    .line 663
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->muf:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(Ljava/lang/Runnable;)V

    .line 665
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->twf:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "resumeVideo: isPaused = true , mIsSurfaceValid = "

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    goto :goto_1

    .line 667
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gf:J

    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dg:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->kgy(ZJZ)V

    .line 670
    :cond_4
    :goto_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 671
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy()V

    .line 672
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 674
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 676
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->rz(J)V

    :cond_5
    return-void
.end method

.method public uq()V
    .locals 4

    .line 703
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    if-nez v0, :cond_0

    return-void

    .line 706
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;->at()V

    const/4 v0, 0x0

    .line 707
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/rz;

    .line 709
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    if-eqz v1, :cond_1

    .line 710
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yo:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gf()V

    .line 712
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->gg:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 713
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->rz:Lcom/bytedance/sdk/component/utils/ft;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/utils/ft;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 715
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    if-eqz v0, :cond_2

    .line 716
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy:Lcom/bytedance/sdk/openadsdk/core/twf/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/twf/noq;->rz()V

    .line 719
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->vg:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wl:J

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/ct/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;IJ)V

    return-void
.end method

.method public vrj()V
    .locals 3

    .line 686
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dta:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 687
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wy()V

    .line 688
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->fi:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 690
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->noq()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->rz(J)V

    :cond_0
    return-void
.end method
