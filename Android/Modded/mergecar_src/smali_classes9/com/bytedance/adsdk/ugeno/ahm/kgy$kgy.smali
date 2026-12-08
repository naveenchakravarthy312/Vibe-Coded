.class public Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/ahm/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# instance fields
.field protected ahm:F

.field protected at:F

.field protected ay:Z

.field protected ct:F

.field protected dg:Z

.field protected fi:F

.field protected fpp:Z

.field protected fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

.field protected gf:F

.field protected gm:Z

.field protected ioy:Z

.field protected kgy:F

.field protected kus:F

.field protected lqi:Landroid/view/ViewGroup$LayoutParams;

.field protected noq:F

.field protected nu:F

.field protected ra:F

.field protected rz:F

.field protected sx:Z

.field protected twf:F

.field protected um:Z

.field protected uq:F

.field protected vs:Z

.field protected xh:Z

.field protected yo:F


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/ugeno/ahm/kgy;)V
    .locals 1

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40000000    # -2.0f

    .line 158
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    .line 159
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    const/4 v0, 0x0

    .line 161
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->rz:F

    .line 162
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->uq:F

    .line 191
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->fpz:Lcom/bytedance/adsdk/ugeno/ahm/kgy;

    return-void
.end method


# virtual methods
.method public kgy()Landroid/view/ViewGroup$LayoutParams;
    .locals 3

    .line 295
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    float-to-int v1, v1

    iget v2, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    float-to-int v2, v2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    .line 296
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->sx:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->noq:F

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    :goto_0
    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 297
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->gm:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->yo:F

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    :goto_1
    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 298
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ay:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->fi:F

    goto :goto_2

    :cond_2
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    :goto_2
    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 299
    iget-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ioy:Z

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->gf:F

    goto :goto_3

    :cond_3
    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    :goto_3
    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    return-object v0
.end method

.method public kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 195
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 199
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "marginLeft"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v2, 0xd

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "marginRight"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "paddingRight"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v2, 0xb

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "paddingBottom"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v2, 0xa

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "width"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v2, 0x9

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "paddingTop"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "minHeight"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_0

    :cond_7
    const/4 v2, 0x7

    goto :goto_0

    :sswitch_7
    const-string v0, "marginBottom"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    goto :goto_0

    :cond_8
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_8
    const-string v0, "padding"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    goto :goto_0

    :cond_9
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_9
    const-string v0, "marginTop"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a

    goto :goto_0

    :cond_a
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_a
    const-string v0, "margin"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    goto :goto_0

    :cond_b
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_b
    const-string v0, "height"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_c

    goto :goto_0

    :cond_c
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_c
    const-string v0, "minWidth"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_d

    goto :goto_0

    :cond_d
    move v2, v1

    goto :goto_0

    :sswitch_d
    const-string v0, "paddingLeft"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_e

    goto :goto_0

    :cond_e
    const/4 v2, 0x0

    :goto_0
    const/high16 p2, -0x40000000    # -2.0f

    const/high16 v0, -0x40800000    # -1.0f

    const-string v3, "wrap_content"

    const-string v4, "match_parent"

    packed-switch v2, :pswitch_data_0

    :goto_1
    return-void

    .line 240
    :pswitch_0
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->noq:F

    .line 241
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->sx:Z

    return-void

    .line 244
    :pswitch_1
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->yo:F

    .line 245
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->gm:Z

    return-void

    .line 264
    :pswitch_2
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->twf:F

    .line 265
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->xh:Z

    return-void

    .line 272
    :pswitch_3
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kus:F

    .line 273
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->fpp:Z

    return-void

    .line 201
    :pswitch_4
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 208
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    return-void

    .line 209
    :cond_f
    invoke-static {p3, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 210
    iput p2, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    return-void

    .line 212
    :cond_10
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    return-void

    .line 268
    :pswitch_5
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->at:F

    .line 269
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->um:Z

    return-void

    .line 234
    :pswitch_6
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->uq:F

    return-void

    .line 252
    :pswitch_7
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->gf:F

    .line 253
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ioy:Z

    return-void

    .line 256
    :pswitch_8
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ra:F

    .line 257
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->vs:Z

    return-void

    .line 248
    :pswitch_9
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->fi:F

    .line 249
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ay:Z

    return-void

    .line 237
    :pswitch_a
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    return-void

    .line 216
    :pswitch_b
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 222
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    return-void

    .line 224
    :cond_11
    invoke-static {p3, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 225
    iput p2, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    return-void

    .line 227
    :cond_12
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    return-void

    .line 231
    :pswitch_c
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->rz:F

    return-void

    .line 260
    :pswitch_d
    invoke-static {p1, p3}, Lcom/bytedance/adsdk/ugeno/fi/fi;->kgy(Landroid/content/Context;Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->nu:F

    .line 261
    iput-boolean v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->dg:Z

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x597a2048 -> :sswitch_d
        -0x5201456c -> :sswitch_c
        -0x48c76ed9 -> :sswitch_b
        -0x40737a52 -> :sswitch_a
        -0x3e464339 -> :sswitch_9
        -0x300fc3ef -> :sswitch_8
        -0x113c6e87 -> :sswitch_7
        -0x7f661e7 -> :sswitch_6
        0x55f4784 -> :sswitch_5
        0x6be2dc6 -> :sswitch_4
        0xc0fb19c -> :sswitch_3
        0x2a8c788b -> :sswitch_2
        0x3a1ea90e -> :sswitch_1
        0x757a12d5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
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

.method public toString()Ljava/lang/String;
    .locals 2

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LayoutParams{mWidth="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->kgy:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mHeight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ahm:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMargin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->ct:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMarginLeft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->noq:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMarginRight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->yo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMarginTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->fi:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMarginBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->gf:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/ahm/kgy$kgy;->lqi:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
