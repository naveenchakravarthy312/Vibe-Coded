.class public Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/kgy;
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;
.implements Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;
.implements Lcom/bytedance/sdk/openadsdk/core/widget/gm$ahm;
.implements Lcom/bytedance/sdk/openadsdk/core/widget/sx$kgy;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/kgy;",
        "Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm<",
        "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
        ">;",
        "Lcom/bytedance/sdk/component/utils/ft$kgy;",
        "Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;",
        "Lcom/bytedance/sdk/openadsdk/core/widget/gm$ahm;",
        "Lcom/bytedance/sdk/openadsdk/core/widget/sx$kgy;"
    }
.end annotation


# instance fields
.field protected final ahm:I

.field at:Landroid/view/View;

.field ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field bmz:Z

.field ct:Landroid/widget/ImageView;

.field dg:I

.field fi:Landroid/widget/ImageView;

.field fpp:Z

.field fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

.field ft:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field gf:Landroid/view/View;

.field gm:I

.field private ikw:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;

.field ioy:Landroid/content/Context;

.field jpc:Z

.field protected final kgy:I

.field kus:I

.field lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

.field private final muf:Ljava/lang/String;

.field noq:Landroid/view/View;

.field nu:Landroid/widget/ImageView;

.field ra:Landroid/view/View;

.field rz:Landroid/view/ViewGroup;

.field sx:I

.field twf:Landroid/widget/TextView;

.field uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

.field um:Z

.field uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

.field private uxe:J

.field vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

.field vs:I

.field wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

.field xh:I

.field yo:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V
    .locals 8

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 153
    invoke-direct/range {v0 .. v7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;ZILcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;Z)V
    .locals 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xe4

    .line 77
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy:I

    const/16 v0, 0xa0

    .line 78
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm:I

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    .line 118
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->jpc:Z

    .line 128
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->bmz:Z

    .line 263
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->muf:Ljava/lang/String;

    .line 138
    instance-of v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/uq;

    if-eqz v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    .line 140
    invoke-virtual {p0, p7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq(Z)V

    .line 141
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    .line 142
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    .line 143
    iput p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gm:I

    .line 144
    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    .line 145
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/16 p2, 0x8

    .line 146
    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq(I)V

    .line 147
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Landroid/content/Context;Landroid/view/View;)V

    .line 148
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq()V

    .line 149
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at()V

    return-void
.end method

.method private ct(I)I
    .locals 3

    .line 477
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg:I

    if-lez v0, :cond_3

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->xh:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 480
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const/high16 v1, 0x43640000    # 228.0f

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 481
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v1

    int-to-float p1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr p1, v2

    .line 483
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    .line 484
    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->xh:I

    int-to-float v2, v2

    mul-float/2addr v2, p1

    float-to-int p1, v2

    if-le p1, v0, :cond_1

    return v0

    :cond_1
    if-ge p1, v1, :cond_2

    return v1

    :cond_2
    return p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private fpz()Z
    .locals 4

    .line 238
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 239
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ib()Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    move v0, v2

    goto :goto_1

    :cond_0
    move v0, v1

    goto :goto_1

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 243
    :goto_1
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vf()I

    move-result v0

    if-ne v0, v2, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;

    return-object p0
.end method

.method private noq(I)V
    .locals 1

    .line 597
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at:Landroid/view/View;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 679
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    .line 680
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    .line 681
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 682
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public ahm(II)V
    .locals 3

    .line 463
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, -0x2

    const/4 v2, -0x1

    if-eq p1, v2, :cond_1

    if-eq p1, v1, :cond_1

    if-lez p1, :cond_2

    .line 468
    :cond_1
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_2
    if-eq p2, v2, :cond_3

    if-eq p2, v1, :cond_3

    if-lez p2, :cond_4

    .line 471
    :cond_3
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 473
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public ahm(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 755
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_0

    .line 756
    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->kgy(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    return-void
.end method

.method public ahm(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 720
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 723
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp:Z

    .line 724
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 725
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/SurfaceHolder;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public ahm(Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

.method public ahm(Z)V
    .locals 0

    return-void
.end method

.method public ahm(ZZ)V
    .locals 1

    .line 442
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    .line 444
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const-string v0, "tt_play_movebar_textpage"

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/nu;->kgy(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 446
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const-string v0, "tt_stop_movebar_textpage"

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/nu;->kgy(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method

.method public ahm(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method at()V
    .locals 9

    .line 158
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->jpc:Z

    if-eqz v0, :cond_0

    const-string v0, "embeded_ad"

    goto :goto_0

    :cond_0
    const-string v0, "embeded_ad_landingpage"

    .line 159
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->hdr()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 161
    const-string v0, "rewarded_video"

    const/4 v1, 0x7

    :goto_1
    move-object v7, v0

    move v8, v1

    goto :goto_2

    .line 162
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zfi()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 164
    const-string v0, "fullscreen_interstitial_ad"

    const/4 v1, 0x5

    goto :goto_1

    .line 165
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wd()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 167
    const-string v0, "banner_ad"

    const/4 v1, 0x2

    goto :goto_1

    :cond_3
    move-object v7, v0

    move v8, v2

    .line 170
    :goto_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 171
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-static {v0, v7}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ft:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 174
    :cond_4
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v3, v7, v8}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    .line 175
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;)V

    .line 176
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->rz(Z)V

    .line 177
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->jpc:Z

    if-eqz v0, :cond_5

    .line 178
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    goto :goto_3

    .line 180
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    .line 181
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->uq(Z)V

    .line 183
    :goto_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 184
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->noq(Z)V

    .line 185
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 193
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ft:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz v1, :cond_6

    .line 194
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 198
    :cond_6
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 199
    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$2;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v3, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    .line 217
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;)V

    invoke-virtual {v3, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;)V

    .line 226
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->rz(Z)V

    .line 227
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-boolean v1, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->jpc:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    .line 228
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    iget-object v1, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;)V

    .line 229
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->noq(Z)V

    .line 230
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ft:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-eqz v0, :cond_7

    .line 231
    iget-object v1, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;)V

    .line 233
    :cond_7
    iget-object v0, v4, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;)V

    return-void

    :cond_8
    move-object v4, p0

    return-void
.end method

.method public ay()Z
    .locals 1

    .line 836
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp:Z

    return v0
.end method

.method public ct()V
    .locals 0

    return-void
.end method

.method dg()Z
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public fi()V
    .locals 1

    .line 694
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ct(Landroid/view/View;)V

    return-void
.end method

.method fpp()V
    .locals 5

    .line 581
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra:Landroid/view/View;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 582
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 583
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 584
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 585
    const-string v1, "X+c+hg61etShTvRSmhSy"

    const/16 v2, 0x249

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMnyYFe3kuJB6ksXuE="

    const-string v4, "de85nBW5X86ET9hxjQivPU8="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public getVideoProgress()J
    .locals 4

    .line 892
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uxe:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    .line 893
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 894
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uxe:J

    .line 896
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz v0, :cond_1

    .line 897
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->gf()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uxe:J

    .line 900
    :cond_1
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uxe:J

    return-wide v0
.end method

.method public gf()V
    .locals 3

    const/16 v0, 0x8

    .line 763
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq(I)V

    .line 764
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 765
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    invoke-interface {v1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->setVisibility(I)V

    .line 767
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    .line 768
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 770
    :cond_1
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq(I)V

    .line 771
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra:Landroid/view/View;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 772
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 773
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at:Landroid/view/View;

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 774
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    .line 775
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Z)V

    :cond_2
    return-void
.end method

.method public gm()Z
    .locals 1

    .line 786
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    return v0
.end method

.method public ioy()Z
    .locals 1

    .line 860
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy()V
    .locals 2

    const/4 v0, 0x0

    .line 557
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(ZZ)V

    .line 558
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp()V

    return-void
.end method

.method public kgy(I)V
    .locals 0

    return-void
.end method

.method public kgy(II)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 425
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result p1

    :cond_0
    if-gtz p1, :cond_1

    return-void

    .line 431
    :cond_1
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kus:I

    .line 432
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gm()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gm:I

    const/16 v1, 0x8

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 435
    :cond_2
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct(I)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vs:I

    goto :goto_1

    .line 433
    :cond_3
    :goto_0
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vs:I

    .line 437
    :goto_1
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kus:I

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vs:I

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm(II)V

    return-void
.end method

.method public kgy(J)V
    .locals 0

    return-void
.end method

.method public kgy(JJ)V
    .locals 0

    return-void
.end method

.method kgy(Landroid/content/Context;Landroid/view/View;)V
    .locals 3

    .line 273
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 275
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->cly()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wd()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vz()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    if-eqz p2, :cond_2

    const/4 p1, 0x1

    .line 279
    invoke-virtual {p2, p1}, Landroid/view/View;->setKeepScreenOn(Z)V

    .line 283
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->wy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz;->vs()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 284
    new-instance p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/uq;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/uq;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 287
    :cond_3
    new-instance p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/rz;-><init>(Landroid/content/Context;)V

    .line 290
    :goto_0
    instance-of v0, p2, Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_4

    .line 291
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    .line 292
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 293
    move-object v1, p2

    check-cast v1, Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const/16 v0, 0x8

    .line 295
    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 296
    check-cast p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    .line 298
    sget p1, Lcom/bytedance/sdk/openadsdk/utils/xh;->ce:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    .line 299
    sget p1, Lcom/bytedance/sdk/openadsdk/utils/xh;->aan:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    .line 300
    sget p1, Lcom/bytedance/sdk/openadsdk/utils/xh;->ti:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo:Landroid/view/View;

    .line 301
    sget p1, Lcom/bytedance/sdk/openadsdk/utils/xh;->yu:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    .line 303
    sget p1, Lcom/bytedance/sdk/openadsdk/utils/xh;->be:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gf:Landroid/view/View;

    .line 304
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    return-void
.end method

.method public kgy(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    const/4 p2, 0x1

    .line 733
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp:Z

    .line 734
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 735
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    invoke-interface {p2, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/graphics/SurfaceTexture;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 880
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 881
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 0

    return-void
.end method

.method public kgy(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 699
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 702
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp:Z

    .line 703
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 704
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/view/SurfaceHolder;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 710
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    invoke-interface {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p2

    if-eq p1, p2, :cond_0

    return-void

    .line 713
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    return-void
.end method

.method kgy(Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 310
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gf:Landroid/view/View;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra:Landroid/view/View;

    if-eqz p2, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gf:Landroid/view/View;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra:Landroid/view/View;

    .line 313
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->eq:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    .line 314
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->xhh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at:Landroid/view/View;

    .line 315
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->tp:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/View;Z)V
    .locals 0

    return-void
.end method

.method public kgy(Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/kgy;)V
    .locals 1

    .line 345
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    if-eqz v0, :cond_0

    .line 346
    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    .line 347
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kus()V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz v0, :cond_1

    .line 255
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;)V

    :cond_1
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/noq$kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;Z)V"
        }
    .end annotation

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 609
    :cond_0
    iget-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    const/4 p3, 0x0

    invoke-virtual {p0, p3, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(ZZ)V

    .line 610
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Landroid/view/View;Landroid/content/Context;)V

    .line 611
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ra:Landroid/view/View;

    if-eqz p2, :cond_1

    .line 612
    invoke-static {p2, p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 614
    :cond_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    if-eqz p2, :cond_2

    .line 615
    invoke-static {p2, p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 618
    :cond_2
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->at:Landroid/view/View;

    invoke-static {p2, p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 619
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 620
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v0

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v2

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    goto :goto_0

    :cond_3
    move-object v5, p1

    .line 623
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    invoke-static {p1, p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 625
    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->em()Ljava/lang/String;

    move-result-object p1

    .line 626
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 p3, 0x4

    if-eqz p2, :cond_7

    .line 627
    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result p1

    const/4 p2, 0x2

    const-string v0, "tt_video_mobile_go_detail"

    if-eq p1, p2, :cond_6

    const/4 p2, 0x3

    if-eq p1, p2, :cond_6

    if-eq p1, p3, :cond_5

    const/4 p2, 0x5

    if-eq p1, p2, :cond_4

    .line 639
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 632
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const-string p2, "tt_video_dial_phone"

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 629
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    const-string p2, "tt_video_download_apk"

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 636
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 643
    :cond_7
    :goto_1
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    if-eqz p2, :cond_8

    .line 644
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 645
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->twf:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 649
    :cond_8
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->bmz:Z

    if-nez p1, :cond_9

    .line 650
    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq(I)V

    :cond_9
    :goto_2
    return-void
.end method

.method public bridge synthetic kgy(Ljava/lang/Object;Ljava/lang/ref/WeakReference;Z)V
    .locals 0

    .line 74
    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 601
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->bmz:Z

    return-void
.end method

.method public kgy(ZZ)V
    .locals 0

    .line 817
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    const/16 p2, 0x8

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method

.method public kgy(ZZZ)V
    .locals 0

    .line 804
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-static {p2, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method

.method public kgy(ILcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;Z)Z
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(ILcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public kgy(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    const/4 v0, 0x0

    .line 746
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpp:Z

    .line 747
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 748
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    invoke-interface {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/ahm;Landroid/graphics/SurfaceTexture;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method kus()V
    .locals 3

    .line 321
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    if-nez v0, :cond_0

    .line 323
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 324
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    .line 325
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ioy:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Landroid/content/Context;Landroid/view/ViewGroup;)V

    .line 326
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fpz:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/kgy;Lcom/bytedance/sdk/openadsdk/core/widget/gm$ahm;)V

    .line 327
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    :cond_0
    return-void
.end method

.method lqi()Z
    .locals 2

    .line 869
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->gm:I

    const/4 v1, 0x4

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->um:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public noq()V
    .locals 0

    return-void
.end method

.method public nu()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 822
    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(ZZ)V

    return-void
.end method

.method public ra()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public rz()Landroid/view/View;
    .locals 1

    .line 527
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public rz(I)V
    .locals 2

    .line 384
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 385
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    if-eqz v0, :cond_0

    .line 386
    invoke-interface {v0, p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public rz(II)V
    .locals 0

    .line 497
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->dg:I

    .line 498
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->xh:I

    return-void
.end method

.method public rz(Landroid/view/ViewGroup;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 520
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_1

    .line 521
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    const/4 p1, 0x0

    .line 523
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq(I)V

    return-void
.end method

.method public rz(Z)V
    .locals 0

    return-void
.end method

.method public sx()V
    .locals 2

    .line 591
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->nu:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 592
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public twf()Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    return-object v0
.end method

.method public um()V
    .locals 2

    .line 572
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 573
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    if-eqz v0, :cond_0

    .line 574
    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->getView()Landroid/view/View;

    move-result-object v0

    .line 575
    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method uq()V
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uq:Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;

    invoke-interface {v0, p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/noq/kgy;)V

    .line 368
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public uq(I)V
    .locals 1

    .line 841
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->sx:I

    .line 842
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->rz:Landroid/view/ViewGroup;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    return-void
.end method

.method public uq(Z)V
    .locals 1

    .line 391
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->jpc:Z

    if-eqz p1, :cond_1

    .line 393
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 394
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    .line 396
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz p1, :cond_3

    .line 397
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    return-void

    .line 400
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->uf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 401
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    .line 403
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->vg:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    if-eqz p1, :cond_3

    .line 404
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Z)V

    :cond_3
    return-void
.end method

.method public vs()V
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->lqi:Lcom/bytedance/sdk/openadsdk/core/widget/gm;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 339
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/widget/gm;->kgy(Z)V

    :cond_0
    return-void
.end method

.method public xh()V
    .locals 2

    .line 549
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/view/View;)V

    .line 550
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/view/View;)V

    .line 551
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 552
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public yo()V
    .locals 7

    .line 532
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->noq:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/view/View;)V

    .line 533
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->yo:Landroid/view/View;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/view/View;)V

    .line 535
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 536
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 537
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/view/View;)V

    .line 538
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->fi:Landroid/widget/ImageView;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 542
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 543
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ct:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_1
    return-void
.end method
