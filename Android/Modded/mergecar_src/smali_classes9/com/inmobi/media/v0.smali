.class public final Lcom/inmobi/media/v0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/a1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/a1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/v0;->a:Lcom/inmobi/media/a1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/inmobi/media/v0;->a:Lcom/inmobi/media/a1;

    invoke-static {v1}, Lcom/inmobi/media/a1;->a(Lcom/inmobi/media/a1;)Lcom/inmobi/media/t0;

    move-result-object v1

    .line 2
    iget-object v2, v0, Lcom/inmobi/media/v0;->a:Lcom/inmobi/media/a1;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v1, :cond_0

    .line 3
    new-instance v1, Lcom/inmobi/media/fg;

    invoke-direct {v1, v4, v3, v3}, Lcom/inmobi/media/fg;-><init>(FLcom/inmobi/media/gg;Ljava/util/ArrayList;)V

    goto/16 :goto_7

    .line 4
    :cond_0
    iget-object v5, v1, Lcom/inmobi/media/t0;->a:Landroid/graphics/RectF;

    .line 5
    invoke-virtual {v5}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    new-instance v1, Lcom/inmobi/media/fg;

    invoke-direct {v1, v4, v3, v3}, Lcom/inmobi/media/fg;-><init>(FLcom/inmobi/media/gg;Ljava/util/ArrayList;)V

    goto/16 :goto_7

    .line 7
    :cond_1
    iget-object v6, v2, Lcom/inmobi/media/a1;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    iget-object v7, v2, Lcom/inmobi/media/a1;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    mul-int/2addr v7, v6

    int-to-float v6, v7

    cmpg-float v7, v6, v4

    if-gtz v7, :cond_2

    .line 8
    new-instance v1, Lcom/inmobi/media/fg;

    invoke-direct {v1, v4, v3, v3}, Lcom/inmobi/media/fg;-><init>(FLcom/inmobi/media/gg;Ljava/util/ArrayList;)V

    goto/16 :goto_7

    .line 11
    :cond_2
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 12
    iget-object v2, v2, Lcom/inmobi/media/a1;->a:Lcom/inmobi/media/b70;

    const/4 v8, 0x2

    .line 13
    new-array v8, v8, [I

    .line 16
    invoke-virtual {v2, v8}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v2, 0x0

    .line 19
    aget v9, v8, v2

    int-to-float v9, v9

    const/4 v10, 0x1

    .line 20
    aget v8, v8, v10

    int-to-float v8, v8

    .line 22
    new-instance v10, Lkotlin/Pair;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-direct {v10, v9, v8}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    invoke-virtual {v10}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-virtual {v10}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    .line 24
    iget-object v10, v1, Lcom/inmobi/media/t0;->b:Ljava/util/ArrayList;

    .line 25
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v12, v2

    :goto_0
    if-ge v12, v11, :cond_3

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Landroid/graphics/RectF;

    .line 26
    new-instance v14, Landroid/graphics/RectF;

    .line 27
    iget v15, v13, Landroid/graphics/RectF;->left:F

    sub-float/2addr v15, v8

    .line 28
    iget v3, v13, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v9

    .line 29
    iget v2, v13, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v8

    .line 30
    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v13, v9

    .line 31
    invoke-direct {v14, v15, v3, v2, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 32
    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    goto :goto_0

    .line 33
    :cond_3
    iget-object v1, v1, Lcom/inmobi/media/t0;->b:Ljava/util/ArrayList;

    .line 34
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    move v8, v4

    goto :goto_2

    .line 120
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v8, v4

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_5

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v3, v3, 0x1

    check-cast v9, Landroid/graphics/RectF;

    .line 121
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    goto :goto_1

    .line 122
    :cond_5
    :goto_2
    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 123
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 124
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 125
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v8, v3, v4

    if-lez v8, :cond_7

    cmpg-float v8, v2, v4

    if-gtz v8, :cond_6

    goto :goto_3

    :cond_6
    mul-float/2addr v3, v2

    .line 130
    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_4

    :cond_7
    :goto_3
    move v2, v4

    :goto_4
    sub-float/2addr v2, v1

    .line 131
    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v1, v6

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    .line 137
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 138
    invoke-static {v1}, Lcom/inmobi/media/ba;->a(F)F

    move-result v1

    .line 140
    new-instance v2, Lcom/inmobi/media/gg;

    .line 141
    iget v3, v5, Landroid/graphics/RectF;->left:F

    .line 142
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v6

    div-float/2addr v3, v6

    .line 143
    invoke-static {v3}, Lcom/inmobi/media/ba;->a(F)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 144
    iget v6, v5, Landroid/graphics/RectF;->top:F

    .line 145
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v8

    div-float/2addr v6, v8

    .line 146
    invoke-static {v6}, Lcom/inmobi/media/ba;->a(F)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 147
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v8

    .line 148
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v9

    div-float/2addr v8, v9

    .line 149
    invoke-static {v8}, Lcom/inmobi/media/ba;->b(F)I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 150
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 151
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v10

    div-float/2addr v5, v10

    .line 152
    invoke-static {v5}, Lcom/inmobi/media/ba;->b(F)I

    move-result v5

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 153
    invoke-direct {v2, v3, v6, v8, v5}, Lcom/inmobi/media/gg;-><init>(FFII)V

    .line 160
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v3, 0x0

    goto/16 :goto_6

    .line 277
    :cond_8
    new-instance v3, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v7, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 278
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v5, :cond_9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v9, v9, 0x1

    .line 279
    check-cast v6, Landroid/graphics/RectF;

    .line 280
    new-instance v8, Lcom/inmobi/media/gg;

    .line 281
    iget v10, v6, Landroid/graphics/RectF;->left:F

    .line 282
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v11

    div-float/2addr v10, v11

    .line 283
    invoke-static {v10}, Lcom/inmobi/media/ba;->a(F)F

    move-result v10

    invoke-static {v4, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 284
    iget v11, v6, Landroid/graphics/RectF;->top:F

    .line 285
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v12

    div-float/2addr v11, v12

    .line 286
    invoke-static {v11}, Lcom/inmobi/media/ba;->a(F)F

    move-result v11

    invoke-static {v4, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 287
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v12

    .line 288
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v13

    div-float/2addr v12, v13

    .line 289
    invoke-static {v12}, Lcom/inmobi/media/ba;->b(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 290
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-static {v6}, Lcom/inmobi/media/ba;->b(F)I

    move-result v6

    int-to-float v6, v6

    .line 291
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v14

    div-float/2addr v6, v14

    invoke-static {v6}, Lcom/inmobi/media/ba;->b(F)I

    move-result v6

    .line 292
    invoke-static {v13, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 293
    invoke-direct {v8, v10, v11, v12, v6}, Lcom/inmobi/media/gg;-><init>(FFII)V

    .line 407
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 409
    :cond_9
    new-instance v4, Lcom/inmobi/media/w0;

    invoke-direct {v4}, Lcom/inmobi/media/w0;-><init>()V

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    .line 410
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v3, v4

    .line 411
    :goto_6
    new-instance v4, Lcom/inmobi/media/fg;

    invoke-direct {v4, v1, v2, v3}, Lcom/inmobi/media/fg;-><init>(FLcom/inmobi/media/gg;Ljava/util/ArrayList;)V

    move-object v1, v4

    .line 412
    :goto_7
    iget-object v2, v0, Lcom/inmobi/media/v0;->a:Lcom/inmobi/media/a1;

    .line 413
    iget-object v3, v2, Lcom/inmobi/media/a1;->h:Lcom/inmobi/media/fg;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 415
    iget-object v3, v2, Lcom/inmobi/media/a1;->d:Lcom/inmobi/media/u0;

    check-cast v3, Lcom/inmobi/media/o60;

    invoke-virtual {v3, v1}, Lcom/inmobi/media/o60;->a(Lcom/inmobi/media/fg;)V

    .line 416
    iput-object v1, v2, Lcom/inmobi/media/a1;->h:Lcom/inmobi/media/fg;

    :cond_a
    return-void
.end method
