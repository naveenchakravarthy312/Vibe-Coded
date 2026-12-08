.class public Lcom/bytedance/sdk/openadsdk/common/ay;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;

.field private at:Landroid/widget/ImageView;

.field private ay:Landroid/view/View;

.field ct:Lcom/bytedance/sdk/openadsdk/common/gm;

.field private final dg:Z

.field private final fi:Landroid/content/Context;

.field private fpp:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

.field private fpz:Landroid/widget/TextView;

.field private ft:Lcom/bytedance/sdk/openadsdk/common/sx;

.field private gf:Landroid/widget/ImageView;

.field private gm:Z

.field private ioy:Z

.field private jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

.field kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

.field private final kus:I

.field private lqi:Landroid/widget/TextView;

.field private final noq:Landroid/widget/RelativeLayout;

.field private nu:Landroid/widget/ImageView;

.field private ra:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

.field final rz:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final sx:Ljava/lang/String;

.field private twf:Landroid/widget/ImageView;

.field private uf:Z

.field private final um:Lcom/bytedance/sdk/component/ra/fi;

.field final uq:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final vg:Ljava/lang/String;

.field private final vs:I

.field private wy:Ljava/lang/String;

.field private xh:Z

.field private final yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;Ljava/lang/String;Z)V
    .locals 2

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->rz:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 75
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 90
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ioy:Z

    .line 97
    const-string v0, "TTTitleNewStyleManager"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->wy:Ljava/lang/String;

    .line 99
    const-string v0, "is_new_style"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->vg:Ljava/lang/String;

    .line 104
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    .line 105
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    .line 106
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 107
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    const/4 p2, 0x1

    if-eqz p3, :cond_0

    .line 108
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lj()Z

    move-result p3

    if-eqz p3, :cond_0

    move p3, p2

    goto :goto_0

    :cond_0
    move p3, v1

    :goto_0
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->dg:Z

    if-eqz p3, :cond_1

    .line 109
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy()F

    move-result p3

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    goto :goto_1

    :cond_1
    move p3, v1

    .line 110
    :goto_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    const/high16 v0, 0x42300000    # 44.0f

    invoke-static {p4, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p4

    add-int/2addr p4, p3

    iput p4, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kus:I

    .line 111
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {p4, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p4

    add-int/2addr p3, p4

    iput p3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->vs:I

    .line 112
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->sx:Ljava/lang/String;

    .line 113
    iput-boolean p6, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gm:Z

    .line 114
    new-instance p3, Lcom/bytedance/sdk/openadsdk/common/gm;

    iget-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gm:Z

    invoke-direct {p3, p1, p4}, Lcom/bytedance/sdk/openadsdk/common/gm;-><init>(Landroid/content/Context;Z)V

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ct:Lcom/bytedance/sdk/openadsdk/common/gm;

    .line 115
    const-string p1, "iab_private_browser"

    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "iab_landing_page"

    .line 116
    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "iab_history_landing_page"

    .line 117
    invoke-virtual {p5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    move v1, p2

    :cond_3
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->uf:Z

    .line 118
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->nu()V

    .line 119
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->at()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/common/ay;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->xh:Z

    return p1
.end method

.method private at()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ay:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 207
    :cond_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$8;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$8;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/common/ay;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->uf:Z

    return p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/common/ay;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gm:Z

    return p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/common/ay;)Lcom/bytedance/sdk/openadsdk/common/sx;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ft:Lcom/bytedance/sdk/openadsdk/common/sx;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/ay;)Landroid/content/Context;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/ay;Lcom/bytedance/sdk/openadsdk/common/sx;)Lcom/bytedance/sdk/openadsdk/common/sx;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ft:Lcom/bytedance/sdk/openadsdk/common/sx;

    return-object p1
.end method

.method private kgy(I)V
    .locals 1

    .line 514
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 515
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 516
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 517
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->twf:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/ay;I)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/ay;Lcom/bytedance/sdk/openadsdk/common/gm;Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Lcom/bytedance/sdk/openadsdk/common/gm;Landroid/view/View;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/common/gm;Landroid/view/View;)V
    .locals 1

    .line 236
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/ay$9;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay$9;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;Lcom/bytedance/sdk/openadsdk/common/gm;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/common/gm;->setOnMenuItemClickListener(Lcom/bytedance/sdk/openadsdk/common/gm$kgy;)V

    .line 342
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/common/gm;->kgy(Landroid/view/View;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/common/ay;Z)Z
    .locals 0

    .line 61
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ioy:Z

    return p1
.end method

.method private kus()V
    .locals 2

    .line 609
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm:Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;->getDislikeTip()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;->show(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/common/ay;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object p0
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/common/ay;)Ljava/lang/String;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->wy:Ljava/lang/String;

    return-object p0
.end method

.method private nu()V
    .locals 4

    .line 124
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 125
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kus:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 126
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 128
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v0, v2}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    .line 129
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->ebs:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->dr:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    .line 131
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->qjb:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    .line 132
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    const v1, 0x1f00002c

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->twf:Landroid/widget/ImageView;

    .line 133
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->bgd:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    .line 134
    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->kgy:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    .line 135
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->ahm:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    .line 136
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->vs()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 138
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 139
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    const v1, 0x800015

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 141
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v3, "tt_titlebar_forward"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 142
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v3, "tt_titlebar_backward"

    invoke-static {v1, v3}, Lcom/bytedance/sdk/component/utils/ay;->uq(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 144
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->uf:Z

    if-eqz v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->fxy:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    goto :goto_0

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->idg:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    .line 149
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 151
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$1;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$5;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$5;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$6;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$6;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->twf:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$7;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$7;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x1

    .line 190
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Z)V

    .line 191
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 192
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 193
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    const-string v1, "#A8FFFFFF"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v2, v3}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 194
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 195
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ay:Landroid/view/View;

    .line 196
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gm:Z

    if-eqz v0, :cond_2

    .line 197
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v2, "privacy_default_close"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v2, "privacy_default_return"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    .line 200
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v2, "landingpage_default_close"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 201
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    const-string v2, "landingpage_default_return"

    invoke-static {v1, v2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/common/ay;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/common/ay;)Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpp:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

    return-object p0
.end method

.method private twf()V
    .locals 5

    .line 568
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    if-nez v0, :cond_0

    .line 569
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/xh;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/common/xh;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    .line 570
    const-string v1, "landing_page"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/xh;->setDislikeSource(Ljava/lang/String;)V

    .line 571
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$3;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/xh;->setCallback(Lcom/bytedance/sdk/openadsdk/common/xh$kgy;)V

    .line 594
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 595
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 596
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm:Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;

    if-nez v1, :cond_1

    .line 597
    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm:Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;

    .line 598
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 600
    const-string v1, "UuAkgSe1esuJQdI="

    const/16 v2, 0x258

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v4, "b9oZnBewbOmFXeRJlR2lBVrgLJIGrg=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 601
    const-string v1, "initDislike error"

    const-string v2, "TTTitleNewStyleManager"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/ApmHelper;->reportCustomError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/common/ay;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ioy:Z

    return p0
.end method

.method private vs()Z
    .locals 2

    .line 631
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fi:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/common/ay;)Lcom/bytedance/sdk/openadsdk/core/ct/noq;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    return-object p0
.end method


# virtual methods
.method public ahm()V
    .locals 5

    .line 380
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 381
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    .line 382
    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->xh:Z

    if-nez v2, :cond_0

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->vs:I

    if-ne v2, v3, :cond_0

    .line 383
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kus:I

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    const-wide/16 v3, 0x12c

    .line 384
    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 385
    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/ay$10;

    invoke-direct {v3, p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/common/ay$10;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;Landroid/widget/RelativeLayout$LayoutParams;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 404
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/ay$11;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$11;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 427
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 429
    const-string v1, "SOYigje1fcuFaNZP"

    const/16 v2, 0x1ad

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v4, "b9oZnBewbOmFXeRJlR2lBVrgLJIGrg=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 3

    .line 507
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->rz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 508
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public ct()Landroid/widget/ImageView;
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->gf:Landroid/widget/ImageView;

    return-object v0
.end method

.method public fi()Ljava/lang/String;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gf()Landroid/widget/TextView;
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    return-object v0
.end method

.method public kgy()Landroid/os/Bundle;
    .locals 4

    .line 219
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 220
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 221
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    if-nez v2, :cond_0

    return-object v1

    .line 225
    :cond_0
    const-string v1, "mainTitle"

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->yo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    const-string v1, "subTitle"

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->fi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 228
    :goto_0
    const-string v3, "titleBarVisible"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 229
    const-string v1, "url"

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    return-object v0

    :cond_2
    return-object v1
.end method

.method public kgy(Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;)V
    .locals 5

    .line 521
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpp:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

    .line 523
    :try_start_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "#A8FFFFFF"

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_1

    .line 524
    :try_start_1
    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 525
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 526
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->clearColorFilter()V

    goto :goto_0

    .line 528
    :cond_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-virtual {p2, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 529
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->nu:Landroid/widget/ImageView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 532
    :cond_1
    :goto_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    if-eqz p2, :cond_3

    .line 533
    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoForward()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 534
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 535
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->clearColorFilter()V

    return-void

    .line 537
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 538
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->at:Landroid/widget/ImageView;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 541
    const-string p2, "WOYolgibZuWBSdx8ghWGJ0n5LIcH"

    const/16 v0, 0x21d

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v2, "b9oZnBewbOmFXeRJlR2lBVrgLJIGrg=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public kgy(Z)V
    .locals 3

    .line 347
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 349
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->noq()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 350
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, " "

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "[\n\r]+"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 351
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->gf()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 352
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->fpz:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_2

    .line 355
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 356
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    if-eqz p1, :cond_1

    .line 357
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x2

    .line 358
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 359
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 363
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kus:I

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 364
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 366
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 367
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    if-eqz p1, :cond_3

    .line 368
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v0, -0x1

    .line 369
    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 370
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->jpc:Lcom/bytedance/sdk/openadsdk/core/ct/ct;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/ct;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 372
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 373
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->vs:I

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 374
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method public noq()Landroid/widget/TextView;
    .locals 1

    .line 495
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    return-object v0
.end method

.method protected ra()V
    .locals 1

    .line 551
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 552
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->kus()V

    return-void

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    if-nez v0, :cond_1

    .line 556
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/ay;->twf()V

    .line 558
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy:Lcom/bytedance/sdk/openadsdk/common/xh;

    if-eqz v0, :cond_2

    .line 559
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/xh;->kgy()V

    :cond_2
    return-void
.end method

.method public rz(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 614
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    .line 618
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 619
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    .line 620
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 621
    const-string v0, "www."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object p1

    :catch_0
    move-exception p1

    .line 623
    const-string v0, "XOs5sQyxaM6O"

    const/16 v2, 0x26f

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v4, "b9oZnBewbOmFXeRJlR2lBVrgLJIGrg=="

    invoke-static {p1, v3, v4, v0, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_2
    return-object v1
.end method

.method public rz()V
    .locals 5

    .line 435
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->noq:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 436
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->um:Lcom/bytedance/sdk/component/ra/fi;

    .line 437
    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->xh:Z

    if-nez v2, :cond_0

    iget v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->kus:I

    if-ne v2, v3, :cond_0

    .line 438
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->vs:I

    filled-new-array {v3, v2}, [I

    move-result-object v2

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    const-wide/16 v3, 0x12c

    .line 439
    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 440
    new-instance v3, Lcom/bytedance/sdk/openadsdk/common/ay$12;

    invoke-direct {v3, p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/common/ay$12;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;Landroid/widget/RelativeLayout$LayoutParams;Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 459
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/ay$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/common/ay$2;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 482
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 484
    const-string v1, "U+cpkQayXc6URtJ/jQM="

    const/16 v2, 0x1e4

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erSVU4A=="

    const-string v4, "b9oZnBewbOmFXeRJlR2lBVrgLJIGrg=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public uq()Lcom/bytedance/sdk/openadsdk/core/ct/noq;
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/noq;

    return-object v0
.end method

.method public uq(Ljava/lang/String;)V
    .locals 2

    .line 638
    new-instance v0, Lcom/bytedance/sdk/openadsdk/common/ay$4;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay$4;-><init>(Lcom/bytedance/sdk/openadsdk/common/ay;Ljava/lang/String;)V

    const-string p1, "iab_more_options"

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    return-void
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 501
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay;->lqi:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
