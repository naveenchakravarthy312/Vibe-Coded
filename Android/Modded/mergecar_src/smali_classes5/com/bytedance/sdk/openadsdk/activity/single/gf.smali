.class public Lcom/bytedance/sdk/openadsdk/activity/single/gf;
.super Lcom/bytedance/sdk/openadsdk/activity/single/rz;
.source "SourceFile"


# instance fields
.field private at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

.field private dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

.field private fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

.field private gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

.field private kus:I

.field public noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

.field private nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

.field private ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

.field private twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

.field private um:Z

.field private vs:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

.field private xh:I

.field private final yo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/activity/single/fi;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;-><init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/activity/single/ahm;)V

    .line 59
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    const/4 p2, 0x0

    .line 408
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->um:Z

    .line 75
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-direct {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    .line 76
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x23

    if-lt p2, p3, :cond_0

    .line 77
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setFitsSystemWindows(Z)V

    .line 79
    :cond_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {p1, p2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 80
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/activity/single/gf$1;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf$1;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private ahm(IZ)I
    .locals 16

    move-object/from16 v0, p0

    .line 144
    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ygf()Ljava/util/List;

    move-result-object v1

    .line 145
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    .line 146
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 147
    iput v2, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kus:I

    const/4 v3, 0x0

    move/from16 v7, p1

    move v12, v3

    :goto_0
    if-ge v12, v2, :cond_9

    add-int/lit8 v4, v2, -0x1

    if-ne v12, v4, :cond_0

    const/4 v4, 0x1

    move v14, v4

    goto :goto_1

    :cond_0
    move v14, v3

    .line 150
    :goto_1
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v10, :cond_1

    .line 152
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ct:Ljava/lang/String;

    invoke-virtual {v10, v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mw(Ljava/lang/String;)V

    .line 155
    :cond_1
    invoke-static {v10}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 157
    invoke-static {v10}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 158
    iget-object v13, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    new-instance v4, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v15, v7, 0x1

    const/4 v9, 0x1

    const/4 v11, 0x0

    move-object v6, v10

    move v8, v12

    move v10, v14

    invoke-direct/range {v4 .. v11}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    move-object v10, v6

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 160
    :cond_2
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v11, v7, 0x1

    invoke-static {v5, v10, v7, v12, v14}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    new-instance v8, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v5, v7, 0x2

    const/4 v13, 0x1

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v15}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    move v11, v5

    goto :goto_4

    .line 163
    :cond_3
    invoke-static {v10}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 165
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v15, v7, 0x1

    invoke-static {v5, v10, v7, v12, v14}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    move v11, v15

    goto :goto_4

    .line 166
    :cond_4
    invoke-static {v10}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 168
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v11, v7, 0x1

    invoke-static {v5, v10, v7, v12, v14}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    new-instance v8, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v5, v7, 0x2

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v15}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 171
    :cond_5
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v15, v7, 0x1

    invoke-static {v5, v10, v7, v12, v14}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :goto_4
    if-eqz p2, :cond_8

    .line 175
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v4, v10}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-nez v14, :cond_6

    .line 178
    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uq()Z

    move-result v5

    if-eqz v5, :cond_8

    if-eqz v4, :cond_8

    .line 179
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    new-instance v8, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v5, v11, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v15}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v5

    goto :goto_5

    .line 183
    :cond_6
    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->rz()Z

    move-result v5

    if-eqz v5, :cond_7

    if-eqz v4, :cond_7

    invoke-static {v10}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 184
    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    new-instance v8, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v5, v11, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v15}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v11, v5

    .line 187
    :cond_7
    invoke-virtual {v10}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fi()Ljava/lang/String;

    move-result-object v4

    .line 188
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 191
    new-instance v8, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    add-int/lit8 v4, v11, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x1

    invoke-direct/range {v8 .. v15}, Lcom/bytedance/sdk/openadsdk/activity/single/ct;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZZZ)V

    iput-object v8, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->vs:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    .line 192
    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v7, v4

    goto :goto_5

    :cond_8
    move v7, v11

    :goto_5
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    :cond_9
    return v7

    :cond_a
    return p1
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)I
    .locals 8

    .line 496
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_9

    .line 497
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 498
    instance-of v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v2, :cond_0

    move-object v3, v1

    check-cast v3, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean v3, v3, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-nez v3, :cond_9

    .line 502
    :cond_0
    iget-boolean v3, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    .line 504
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    .line 506
    iget-object v5, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v5

    .line 509
    iget-object v6, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v6}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/lqi;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 511
    invoke-virtual {v6}, Lcom/bytedance/sdk/openadsdk/core/model/lqi;->rz()I

    move-result v6

    goto :goto_1

    :cond_1
    const/16 v6, 0xa

    .line 516
    :goto_1
    instance-of v7, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz v7, :cond_4

    if-eqz v5, :cond_2

    :goto_2
    add-int/2addr v0, v6

    goto :goto_3

    .line 521
    :cond_2
    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    if-eqz v1, :cond_3

    int-to-double v2, v0

    .line 523
    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v0

    add-double/2addr v2, v0

    double-to-int v0, v2

    goto :goto_3

    :cond_3
    int-to-long v0, v0

    const-wide/16 v2, 0xa

    add-long/2addr v0, v2

    long-to-int v0, v0

    goto :goto_3

    :cond_4
    if-eqz v2, :cond_8

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    if-eqz v3, :cond_7

    .line 532
    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->war()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    .line 537
    :cond_6
    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->gm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result v2

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fpz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result v1

    add-int/2addr v2, v1

    add-int/2addr v0, v2

    goto :goto_3

    .line 539
    :cond_7
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uq()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 541
    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v2, :cond_8

    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jzz()Z

    move-result v2

    if-nez v2, :cond_8

    .line 542
    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->uq()I

    move-result v1

    add-int/2addr v0, v1

    :cond_8
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    :cond_9
    return v0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    return-object p0
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 5

    .line 415
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-nez p3, :cond_1

    if-eqz p2, :cond_0

    .line 416
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->d_()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 417
    new-instance p3, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$uq;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    invoke-direct {p3, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$uq;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;)V

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    goto :goto_0

    .line 419
    :cond_0
    new-instance p3, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$kgy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    invoke-direct {p3, v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;)V

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    .line 423
    :cond_1
    :goto_0
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->ahm()V

    .line 424
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)I

    move-result p3

    .line 426
    instance-of v0, p2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    move-object v2, p2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-nez v2, :cond_2

    iget-boolean v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-nez v2, :cond_2

    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v2, :cond_2

    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jzz()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 428
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->uq()V

    goto/16 :goto_2

    .line 430
    :cond_2
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    iget-object v3, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2, p3, v3}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(ILcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    if-eqz v0, :cond_3

    .line 431
    move-object v2, p2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-eqz v2, :cond_3

    .line 433
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    goto :goto_2

    .line 436
    :cond_3
    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->war()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 441
    instance-of v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    iget-object v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 442
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v1

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    if-eqz v0, :cond_6

    .line 443
    iget-boolean v4, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-nez v4, :cond_5

    iget-object v4, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 444
    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_6

    :cond_5
    move v3, v1

    :cond_6
    if-nez v2, :cond_7

    if-eqz v3, :cond_a

    .line 446
    :cond_7
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    invoke-virtual {v2, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    goto :goto_2

    .line 450
    :cond_8
    iget-boolean v2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-eqz v2, :cond_9

    .line 451
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    iget-object v3, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v4, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->xh:Z

    invoke-virtual {v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V

    goto :goto_2

    :cond_9
    if-eqz v0, :cond_a

    .line 454
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    iget-object v3, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->uq()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->rz(I)V

    :cond_a
    :goto_2
    if-eqz v0, :cond_b

    .line 461
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz v2, :cond_b

    if-nez p1, :cond_b

    .line 462
    iget-object p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->gf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    mul-int/lit16 p3, p3, 0x3e8

    int-to-long v3, p3

    invoke-interface {v2, p1, v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;J)V

    .line 465
    :cond_b
    instance-of p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    const/16 p3, 0x8

    if-eqz p1, :cond_d

    .line 467
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->xh:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->xh:I

    const/4 p1, 0x0

    .line 468
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(F)V

    .line 469
    iget-object p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 470
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    return-void

    .line 472
    :cond_c
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->rz(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-void

    :cond_d
    if-eqz v0, :cond_12

    .line 475
    move-object p1, p2

    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-eqz p1, :cond_e

    .line 477
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    return-void

    .line 479
    :cond_e
    iget-boolean p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-eqz p1, :cond_f

    iget-object p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 481
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->xh:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->xh:I

    .line 483
    :cond_f
    iget-boolean p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-nez p1, :cond_11

    iget-object p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_3

    .line 488
    :cond_10
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->rz(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-void

    .line 485
    :cond_11
    :goto_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    :cond_12
    return-void
.end method

.method private ay()V
    .locals 2

    .line 202
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/gf$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf$2;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gf;->kgy(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/utils/gf$kgy;)Lcom/bytedance/sdk/openadsdk/utils/kus;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    .line 215
    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/gf$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf$3;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)V

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy(Lcom/bytedance/sdk/openadsdk/utils/vs;)V

    return-void
.end method

.method private gm()V
    .locals 7

    .line 96
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs(Ljava/lang/String;)Z

    move-result v0

    .line 97
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 98
    invoke-direct {p0, v2, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm(IZ)I

    move-result v2

    .line 101
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 102
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    add-int/lit8 v5, v2, 0x1

    const/4 v6, 0x1

    invoke-static {v3, v4, v2, v5, v6}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v5

    .line 105
    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(IZ)V

    return-void
.end method

.method private ioy()V
    .locals 7

    .line 224
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/kgy;->ahm(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 229
    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    .line 232
    :goto_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Landroid/app/Activity;IZ)[F

    move-result-object v0

    .line 238
    aget v2, v0, v3

    float-to-int v2, v2

    .line 239
    aget v0, v0, v1

    float-to-int v0, v0

    .line 241
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 244
    instance-of v5, v4, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v5, :cond_2

    .line 245
    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    .line 247
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v4, v5

    goto :goto_1

    .line 249
    :cond_3
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 252
    :goto_1
    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v6, 0x11

    if-ne v5, v2, :cond_5

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v5, v0, :cond_5

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-eq v5, v6, :cond_4

    goto :goto_2

    :cond_4
    move v1, v3

    .line 256
    :cond_5
    :goto_2
    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 257
    iput v0, v4, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 258
    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-eqz v1, :cond_6

    .line 261
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    return-void
.end method

.method private static kgy(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    .locals 8

    .line 114
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->hdr()Z

    move-result v0

    .line 115
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 117
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getDurationSlotType()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 120
    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)V

    return-object v1

    :cond_2
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .line 122
    new-instance p0, Lcom/bytedance/sdk/openadsdk/activity/single/noq;

    move v7, v6

    move v6, v5

    move v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/activity/single/noq;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/ahm;Lcom/bytedance/sdk/openadsdk/core/model/ioy;IIZ)V

    return-object v2
.end method

.method private kgy(IZ)V
    .locals 0

    .line 129
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kus()Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ct()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 139
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ay()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/activity/single/gf;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ioy()V

    return-void
.end method

.method private rz(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 4

    .line 552
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    const-string v1, "tt_multiple_ad_indicator"

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 553
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    .line 554
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kus:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p1, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 555
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 556
    const-string v0, "Tv4plBe5StKSWNJTmDCkAVXqKI0="

    const/16 v1, 0x22c

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40StCFN5zmMTa9gyYdG0g=="

    const-string v3, "aOs8phS1fcSIZtZEgwS0BVrgLJIGrg=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 557
    const-string v0, "SeqSwitchLayoutManager"

    const-string v1, "updateCurrentAdIndex: "

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private uq(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 2

    .line 579
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 580
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->yo(Landroid/view/View;)V

    .line 581
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    .line 584
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    if-eqz v0, :cond_1

    .line 588
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->yo(Landroid/view/View;)V

    .line 589
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;->getITopLayout()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->yo(Landroid/view/View;)V

    .line 590
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    .line 592
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_2

    .line 593
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->rz()V

    .line 597
    :cond_2
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    if-eqz v0, :cond_3

    .line 598
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/yo;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/yo;->sm()V

    .line 601
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_4

    .line 602
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->rz()V

    :cond_4
    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 608
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ahm()V

    .line 609
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 610
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz()V

    .line 612
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_1

    const/4 v1, -0x1

    .line 613
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->ahm(I)V

    .line 615
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz v0, :cond_2

    .line 616
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy()V

    :cond_2
    return-void
.end method

.method public ahm(Landroid/app/Activity;)V
    .locals 1

    .line 949
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->ahm(Landroid/app/Activity;)V

    .line 950
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 951
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)V
    .locals 3

    .line 733
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 737
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(I)V

    .line 738
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_4

    .line 739
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->ahm()V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 742
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->ahm(I)V

    .line 743
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_4

    .line 744
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy()V

    return-void

    :cond_2
    const/4 p1, 0x3

    if-eq p2, p1, :cond_3

    const/4 p1, 0x4

    if-ne p2, p1, :cond_4

    .line 749
    :cond_3
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ikw()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 750
    const-string p2, "VeE5nAWlWcuBU9JPvwWhPF7NJZQNu2zD"

    const/16 v0, 0x2ee

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE40StCFN5zmMTa9gyYdG0g=="

    const-string v2, "aOs8phS1fcSIZtZEgwS0BVrgLJIGrg=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 751
    const-string p2, "SeqSwitchLayoutManager"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public at()Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;
    .locals 1

    .line 709
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    return-object v0
.end method

.method public fi()I
    .locals 1

    .line 713
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_0

    .line 714
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public fpp()V
    .locals 1

    .line 988
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_0

    .line 989
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->gf()V

    :cond_0
    return-void
.end method

.method public gf()V
    .locals 1

    .line 957
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->gf()V

    .line 958
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 959
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->sx()V

    :cond_0
    return-void
.end method

.method public kgy()V
    .locals 0

    .line 90
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy()V

    .line 91
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gm()V

    return-void
.end method

.method public kgy(F)V
    .locals 1

    .line 697
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 700
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/vs/kgy;->setProgress(F)V

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-nez p1, :cond_1

    .line 701
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/vs/kgy;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 702
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/vs/kgy;->setVisibility(I)V

    return-void

    :cond_1
    if-lez p1, :cond_2

    .line 703
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/vs/kgy;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    .line 704
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/vs/kgy;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public kgy(I)V
    .locals 2

    .line 721
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    .line 723
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(I)V

    return-void

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 725
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->ahm(I)V

    :cond_1
    return-void
.end method

.method public kgy(II)V
    .locals 2

    .line 563
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(II)V

    if-ltz p1, :cond_1

    .line 565
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->rz:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 566
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p2

    const-string v0, "tt_multiple_playable_wait_tips"

    invoke-static {p2, v0}, Lcom/bytedance/sdk/component/utils/ay;->ahm(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    .line 567
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p2, p1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 569
    :cond_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->rz:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setText(Ljava/lang/CharSequence;)V

    .line 571
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    return-void

    .line 573
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setVisibility(I)V

    return-void
.end method

.method public kgy(Landroid/app/Activity;)V
    .locals 3

    .line 636
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/app/Activity;)V

    .line 637
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 638
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ahm(Landroid/app/Activity;)V

    .line 641
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->sx()I

    move-result p1

    .line 642
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 643
    iget v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    if-lt v2, p1, :cond_1

    .line 644
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fpp()V

    goto :goto_0

    .line 647
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz p1, :cond_3

    .line 648
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->rz()V

    .line 650
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz p1, :cond_4

    .line 651
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/utils/kus;->rz()V

    .line 655
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ay()Z

    move-result p1

    if-nez p1, :cond_5

    .line 656
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vvg()Z

    move-result p1

    if-nez p1, :cond_5

    .line 657
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$rz;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    const/4 p1, 0x0

    .line 661
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    return-void
.end method

.method public kgy(Landroid/os/Bundle;)V
    .locals 4

    .line 274
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/os/Bundle;)V

    .line 275
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-direct {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    .line 277
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 281
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {v1, v2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    new-instance p1, Lcom/bytedance/sdk/openadsdk/vs/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-direct {p1, v1}, Lcom/bytedance/sdk/openadsdk/vs/kgy;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    .line 283
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {p1, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x50

    .line 284
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 285
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->gf:Lcom/bytedance/sdk/openadsdk/vs/kgy;

    invoke-virtual {v1, v2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-direct {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 289
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextColor(I)V

    .line 290
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setTextSize(F)V

    .line 291
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p1, v3, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/fi;->setShadowLayer(FFFI)V

    .line 292
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 293
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    const/high16 v3, 0x42700000    # 60.0f

    invoke-static {v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 294
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const v2, 0x800035

    .line 295
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 296
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->at:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-virtual {v2, v3, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    new-instance p1, Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-direct {p1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    .line 300
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v3}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    .line 302
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->fi:Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/top/rz;->setShowDislike(Z)V

    .line 304
    new-instance p1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;-><init>(ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 305
    invoke-virtual {p0, v1, v1, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    .line 306
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ra:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy/kgy;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy/kgy;->kgy(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 2

    .line 878
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/view/View;)V

    .line 879
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 882
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 883
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public kgy(Landroid/view/View;Z)V
    .locals 1

    .line 888
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Landroid/view/View;Z)V

    .line 889
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 892
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x4

    .line 895
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 896
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->getChildCount()I

    move-result v0

    if-eqz p2, :cond_2

    .line 898
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;I)V

    return-void

    .line 900
    :cond_2
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 2

    .line 838
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 842
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPlayableLoadingDismiss [scene=]"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    .line 843
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    if-eqz p1, :cond_1

    .line 844
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz p1, :cond_1

    .line 845
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->noq()V

    .line 848
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object p1

    .line 849
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz v0, :cond_3

    .line 850
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 852
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 855
    :cond_2
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;->gm()V

    :cond_3
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 8

    .line 760
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_2

    .line 766
    instance-of p1, v0, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz p1, :cond_2

    .line 768
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    if-eqz p1, :cond_1

    .line 769
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->kus()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    const-wide/16 v0, 0x0

    .line 771
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->nu:I

    add-int/lit8 p1, p1, 0x1

    .line 773
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v4, v4, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->e_()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Lcom/bytedance/sdk/openadsdk/activity/single/gf$4;

    invoke-direct {v7, p0, v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/gf$4;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/gf;JI)V

    const-string v6, "dislike_skip"

    invoke-static/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm/ahm;)V

    .line 790
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf()Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    move-result-object p1

    if-nez p1, :cond_3

    .line 793
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kus()Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    move-result-object p1

    .line 795
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V
    .locals 4

    .line 317
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    goto/16 :goto_2

    .line 324
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_2

    .line 328
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->sx()I

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 330
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v1, :cond_2

    iget v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    add-int/2addr v1, p1

    goto :goto_0

    :cond_2
    move v1, v0

    .line 331
    :goto_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 332
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    :cond_3
    if-nez p2, :cond_4

    .line 335
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->noq()V

    return-void

    .line 340
    :cond_4
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v1, :cond_9

    if-ne v1, p2, :cond_5

    goto :goto_2

    .line 344
    :cond_5
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kus()V

    .line 345
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq()V

    .line 347
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 349
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->removeView(Landroid/view/View;)V

    .line 351
    :cond_6
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fpp()V

    .line 352
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iput-boolean v0, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    .line 354
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->uq()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 355
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    instance-of v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz v2, :cond_9

    .line 357
    iget v1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    add-int/2addr v1, p1

    .line 358
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 359
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    .line 361
    :goto_1
    instance-of v2, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v2, :cond_9

    if-eq v1, p2, :cond_9

    .line 362
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 363
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_8

    .line 364
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 369
    :cond_8
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->fpp()V

    .line 377
    :cond_9
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-static {v1}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_a

    :goto_2
    return-void

    .line 380
    :cond_a
    iput-boolean p1, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    .line 381
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 382
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 383
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    .line 385
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy:Landroid/app/Activity;

    invoke-virtual {p2, v1, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ahm(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    .line 386
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy()Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    move-result-object p2

    if-eqz p2, :cond_d

    .line 388
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 391
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    if-ne v1, v2, :cond_b

    .line 392
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 393
    :cond_b
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_c

    .line 394
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 397
    :cond_c
    :goto_3
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_d

    .line 398
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->nu:Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p2, v2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_d
    if-eqz p1, :cond_e

    .line 402
    iget v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    :cond_e
    :goto_4
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_f

    .line 403
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p2, p1, v1, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 405
    :cond_f
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->uq:Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Z)V
    .locals 2

    .line 861
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Z)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 868
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setIsHappenInteraction [scene=]"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-boolean v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    .line 869
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    if-eqz p1, :cond_1

    .line 870
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz p1, :cond_1

    .line 871
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;ZZZI)V
    .locals 2

    .line 802
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    if-eq v0, p1, :cond_0

    goto :goto_1

    .line 808
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kus()Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 810
    new-instance v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-direct {v1, p5, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;-><init>(ILcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V

    .line 811
    iget-object p1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->kgy:Landroid/os/Bundle;

    const-string p5, "isSkip"

    invoke-virtual {p1, p5, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 812
    iget-object p1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->kgy:Landroid/os/Bundle;

    const-string p2, "force"

    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 813
    iget-object p1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;->kgy:Landroid/os/Bundle;

    const-string p2, "isFromLandingPage"

    invoke-virtual {p1, p2, p4}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 814
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/fi;Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ct;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;Z)V
    .locals 1

    .line 828
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/kgy;Z)V

    if-eqz p1, :cond_0

    .line 829
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-ne p1, v0, :cond_0

    .line 830
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz p1, :cond_0

    .line 831
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->ahm(Z)V

    :cond_0
    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 925
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->kgy(Z)V

    .line 926
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 927
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->rz(Z)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;I)Z
    .locals 1

    .line 913
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public kus()Lcom/bytedance/sdk/openadsdk/activity/single/ct;
    .locals 4

    .line 665
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->vs:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v0, :cond_0

    return-object v0

    .line 668
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_1

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 669
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1
    if-le v1, v0, :cond_3

    .line 670
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 671
    instance-of v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v3, :cond_2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-eqz v3, :cond_2

    .line 672
    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->vs:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 676
    :cond_3
    :goto_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->vs:Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    return-object v0
.end method

.method public noq()V
    .locals 1

    .line 917
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->noq()V

    .line 918
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 919
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->twf()V

    :cond_0
    return-void
.end method

.method public nu()Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    .locals 1

    .line 970
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    return-object v0
.end method

.method public ra()I
    .locals 1

    .line 965
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->xh:I

    return v0
.end method

.method public rz()V
    .locals 2

    .line 622
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->rz()V

    .line 623
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 624
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->kus()V

    .line 626
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_1

    const/4 v1, -0x1

    .line 627
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->kgy(I)V

    .line 629
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->noq:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz v0, :cond_2

    .line 630
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/utils/kus;->ahm()V

    :cond_2
    return-void
.end method

.method public sx()I
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public twf()Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    .locals 4

    .line 680
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 683
    :cond_0
    iget v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->ra:I

    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 684
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 685
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 686
    instance-of v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    if-eqz v3, :cond_2

    goto :goto_0

    .line 689
    :cond_2
    instance-of v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->noq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->dg:Z

    if-eqz v3, :cond_1

    :goto_0
    return-object v2

    :cond_3
    return-object v1
.end method

.method public um()V
    .locals 1

    .line 980
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->twf:Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;

    if-eqz v0, :cond_0

    .line 981
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm$ahm;->fi()V

    :cond_0
    return-void
.end method

.method public uq()Z
    .locals 4

    .line 819
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 822
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->yo:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    .line 823
    instance-of v2, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    if-eqz v2, :cond_1

    check-cast v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/ct;->kgy:Z

    if-eqz v0, :cond_1

    return v3

    :cond_1
    return v1
.end method

.method public vs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;"
        }
    .end annotation

    .line 975
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ygf()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public yo()V
    .locals 1

    .line 933
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/rz;->yo()V

    .line 934
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/gf;->dg:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v0, :cond_0

    .line 935
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->uq()V

    :cond_0
    return-void
.end method
