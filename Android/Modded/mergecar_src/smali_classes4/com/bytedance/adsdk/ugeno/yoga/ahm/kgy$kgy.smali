.class public Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;
.super Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field public bmz:I

.field private dta:Z

.field public ft:F

.field private ftg:Z

.field private gbb:Z

.field public ikw:I

.field public jpc:I

.field private mca:Z

.field public muf:I

.field public mw:F

.field private tp:Z

.field public uf:I

.field public uxe:I

.field public vg:F

.field public vrj:I

.field private wl:Z

.field public wy:F


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/kgy;)V
    .locals 0

    .line 314
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;-><init>(Lcom/bytedance/adsdk/ugeno/ahm/kgy;)V

    const/4 p1, 0x1

    .line 280
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->jpc:I

    const/4 p1, 0x0

    .line 281
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    const/high16 p1, 0x3f800000    # 1.0f

    .line 282
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    .line 283
    sget-object p1, Lcom/bytedance/adsdk/ugeno/yoga/kgy;->kgy:Lcom/bytedance/adsdk/ugeno/yoga/kgy;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yoga/kgy;->kgy()I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uf:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 284
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    .line 285
    sget-object p1, Lcom/bytedance/adsdk/ugeno/yoga/twf;->ahm:Lcom/bytedance/adsdk/ugeno/yoga/twf;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yoga/twf;->kgy()I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->bmz:I

    return-void
.end method

.method private uq()V
    .locals 7

    .line 418
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    instance-of v0, v0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;

    if-eqz v0, :cond_1

    .line 419
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    check-cast v0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;->xrn()Lcom/bytedance/adsdk/ugeno/yoga/ct;

    move-result-object v0

    sget-object v1, Lcom/bytedance/adsdk/ugeno/yoga/ct;->rz:Lcom/bytedance/adsdk/ugeno/yoga/ct;

    const/4 v2, 0x1

    const/high16 v3, -0x40000000    # -2.0f

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, -0x40800000    # -1.0f

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    .line 420
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;->vrj()I

    move-result v0

    if-ne v0, v4, :cond_0

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->kgy:F

    cmpl-float v0, v0, v6

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    .line 421
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;->lb()Z

    move-result v0

    if-nez v0, :cond_0

    .line 422
    iput v3, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->kgy:F

    .line 423
    iput v5, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    .line 424
    iput v5, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    .line 425
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mca:Z

    .line 426
    iput v6, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    .line 429
    :cond_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    check-cast v0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy;->xrn()Lcom/bytedance/adsdk/ugeno/yoga/ct;

    move-result-object v0

    sget-object v1, Lcom/bytedance/adsdk/ugeno/yoga/ct;->kgy:Lcom/bytedance/adsdk/ugeno/yoga/ct;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    .line 430
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;->mw()I

    move-result v0

    if-ne v0, v4, :cond_1

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm:F

    cmpl-float v0, v0, v6

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    .line 431
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/kgy;->lb()Z

    move-result v0

    if-nez v0, :cond_1

    .line 432
    iput v3, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm:F

    .line 433
    iput v5, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    .line 434
    iput v5, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    .line 435
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mca:Z

    .line 436
    iput v6, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    :cond_1
    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;
    .locals 4

    .line 370
    invoke-direct {p0}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uq()V

    .line 371
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->kgy:F

    float-to-int v1, v1

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm:F

    float-to-int v2, v2

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;-><init>(II)V

    .line 372
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->sx:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->noq:F

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ct:F

    :goto_0
    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->at(F)V

    .line 373
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->gm:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->yo:F

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ct:F

    :goto_1
    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kus(F)V

    .line 374
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ay:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->fi:F

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ct:F

    :goto_2
    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->nu(F)V

    .line 375
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ioy:Z

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->gf:F

    goto :goto_3

    :cond_3
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ct:F

    :goto_3
    float-to-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->twf(F)V

    .line 376
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->jpc:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->kgy(F)V

    .line 377
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uf:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ct(F)V

    .line 378
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm(F)V

    .line 379
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->rz(F)V

    .line 380
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->rz:F

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->dg(F)V

    .line 381
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uq:F

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->xh(F)V

    .line 383
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mca:Z

    if-eqz v1, :cond_4

    .line 384
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->uq(F)V

    .line 386
    :cond_4
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->bmz:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->noq(F)V

    .line 387
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ftg:Z

    if-eqz v1, :cond_5

    .line 388
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ikw:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->yo(F)V

    .line 390
    :cond_5
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wl:Z

    if-eqz v1, :cond_6

    .line 391
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uxe:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->gf(F)V

    .line 393
    :cond_6
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->gbb:Z

    if-eqz v1, :cond_7

    .line 394
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->muf:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->fi(F)V

    .line 396
    :cond_7
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->dta:Z

    if-eqz v1, :cond_8

    .line 397
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vrj:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ra(F)V

    .line 399
    :cond_8
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->tp:Z

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->rz()Z

    move-result v1

    if-eqz v1, :cond_9

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mw:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-lez v3, :cond_9

    .line 400
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->vs(F)V

    .line 401
    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->rz(F)V

    .line 402
    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;->ahm(F)V

    :cond_9
    return-object v0
.end method

.method public synthetic kgy()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 279
    invoke-virtual {p0}, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm()Lcom/bytedance/adsdk/ugeno/yoga/ahm/rz$kgy;

    move-result-object v0

    return-object v0
.end method

.method public kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 319
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 322
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "alignSelf"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v3, 0xa

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "flexGrow"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "flexShrink"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "position"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_4
    const-string v0, "right"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_5
    const-string v0, "ratio"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_6
    const-string v0, "order"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_0

    :cond_7
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_7
    const-string v0, "left"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto :goto_0

    :cond_8
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_8
    const-string v0, "top"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    goto :goto_0

    :cond_9
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_9
    const-string v0, "bottom"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    goto :goto_0

    :cond_a
    move v3, v2

    goto :goto_0

    :sswitch_a
    const-string v0, "flexBasis"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    goto :goto_0

    :cond_b
    move v3, v1

    :goto_0
    const/4 p2, 0x0

    packed-switch v3, :pswitch_data_0

    :goto_1
    return-void

    .line 339
    :pswitch_0
    invoke-static {p3}, Lcom/bytedance/adsdk/ugeno/yoga/kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yoga/kgy;

    move-result-object p1

    .line 340
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yoga/kgy;->kgy()I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uf:I

    return-void

    .line 328
    :pswitch_1
    invoke-static {p3, p2}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    return-void

    :pswitch_2
    const/high16 p1, 0x3f800000    # 1.0f

    .line 331
    invoke-static {p3, p1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    return-void

    .line 343
    :pswitch_3
    invoke-static {p3}, Lcom/bytedance/adsdk/ugeno/yoga/twf;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yoga/twf;

    move-result-object p1

    .line 344
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/yoga/twf;->kgy()I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->bmz:I

    return-void

    .line 359
    :pswitch_4
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->dta:Z

    .line 360
    invoke-static {p3, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vrj:I

    return-void

    .line 363
    :pswitch_5
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->tp:Z

    .line 364
    invoke-static {p3, p2}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;F)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mw:F

    return-void

    .line 325
    :pswitch_6
    invoke-static {p3, v2}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->jpc:I

    return-void

    .line 355
    :pswitch_7
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->gbb:Z

    .line 356
    invoke-static {p3, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->muf:I

    return-void

    .line 347
    :pswitch_8
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ftg:Z

    .line 348
    invoke-static {p3, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ikw:I

    return-void

    .line 351
    :pswitch_9
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wl:Z

    .line 352
    invoke-static {p3, v1}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;I)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uxe:I

    return-void

    .line 334
    :pswitch_a
    iput-boolean v2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->mca:Z

    const/high16 p2, -0x40800000    # -1.0f

    .line 335
    invoke-static {p3, p2}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    .line 336
    invoke-static {p1, p2}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a52083b -> :sswitch_a
        -0x527265d5 -> :sswitch_9
        0x1c155 -> :sswitch_8
        0x32a007 -> :sswitch_7
        0x651874e -> :sswitch_6
        0x674500b -> :sswitch_5
        0x677c21c -> :sswitch_4
        0x2c929929 -> :sswitch_3
        0x3d759362 -> :sswitch_2
        0x67ef5bac -> :sswitch_1
        0x6953cff1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public rz()Z
    .locals 3

    .line 409
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->kgy:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return v2

    .line 413
    :cond_0
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->kgy:F

    const/high16 v1, -0x40000000    # -2.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ahm:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LayoutParams{mOrder="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->jpc:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFlexGrow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ft:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFlexShrink="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->wy:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAlignSelf="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFlexBasis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vg:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->bmz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->ikw:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->uxe:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLeft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->muf:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/yoga/ahm/kgy$kgy;->vrj:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
