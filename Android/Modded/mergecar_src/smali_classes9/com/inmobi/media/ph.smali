.class public final Lcom/inmobi/media/ph;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Landroid/view/View;I)Z
    .locals 12

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 3
    invoke-virtual {p0, v0, p2, p3}, Lcom/inmobi/media/ph;->a(Landroid/view/View;Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v2

    :goto_2
    if-eqz v0, :cond_10

    .line 5
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    add-int/2addr p1, v2

    .line 7
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    :goto_3
    if-ge p1, v4, :cond_10

    .line 8
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_f

    .line 10
    instance-of v6, p2, Lcom/inmobi/media/b70;

    if-nez v6, :cond_3

    goto/16 :goto_9

    .line 14
    :cond_3
    instance-of v6, v5, Lcom/inmobi/media/us;

    if-eqz v6, :cond_4

    goto/16 :goto_a

    .line 19
    :cond_4
    instance-of v6, v5, Lcom/inmobi/media/j70;

    if-eqz v6, :cond_5

    goto/16 :goto_9

    .line 23
    :cond_5
    move-object v6, p2

    check-cast v6, Lcom/inmobi/media/b70;

    .line 24
    invoke-virtual {v6}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-interface {v7, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    goto :goto_4

    :cond_6
    move v7, v1

    :goto_4
    if-eqz v7, :cond_7

    goto/16 :goto_a

    .line 25
    :cond_7
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2, v7}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 26
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v5, v8}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 27
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9}, Landroid/graphics/Rect;-><init>()V

    .line 28
    invoke-virtual {v9, v7, v8}, Landroid/graphics/Rect;->setIntersect(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v8

    .line 29
    iget v10, v7, Landroid/graphics/Rect;->right:I

    iget v11, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v10, v11

    iget v11, v7, Landroid/graphics/Rect;->bottom:I

    iget v7, v7, Landroid/graphics/Rect;->top:I

    sub-int/2addr v11, v7

    mul-int/2addr v11, v10

    iget v7, v9, Landroid/graphics/Rect;->right:I

    iget v10, v9, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v10

    iget v10, v9, Landroid/graphics/Rect;->bottom:I

    iget v9, v9, Landroid/graphics/Rect;->top:I

    sub-int/2addr v10, v9

    mul-int/2addr v10, v7

    sub-int/2addr v11, v10

    .line 30
    invoke-virtual {v6}, Lcom/inmobi/media/b70;->getConfiguredArea()J

    move-result-wide v6

    long-to-float v6, v6

    int-to-float v7, p3

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v7, v9

    mul-float/2addr v7, v6

    if-eqz v8, :cond_f

    int-to-float v6, v11

    cmpg-float v6, v6, v7

    if-gez v6, :cond_f

    .line 31
    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v6

    const v7, 0x3e99999a    # 0.3f

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_8

    goto :goto_a

    .line 35
    :cond_8
    instance-of v6, v5, Landroid/widget/ImageView;

    if-eqz v6, :cond_9

    move-object v6, v5

    check-cast v6, Landroid/widget/ImageView;

    invoke-virtual {v6}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_9

    goto :goto_9

    .line 40
    :cond_9
    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    instance-of v6, v6, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v6, :cond_a

    .line 41
    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v6

    if-nez v6, :cond_b

    goto :goto_5

    .line 43
    :cond_a
    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-nez v6, :cond_b

    :goto_5
    move v6, v2

    goto :goto_6

    :cond_b
    move v6, v1

    .line 47
    :goto_6
    invoke-virtual {v5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    instance-of v7, v7, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v7, :cond_c

    .line 48
    invoke-virtual {v5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v5

    if-nez v5, :cond_d

    goto :goto_7

    .line 50
    :cond_c
    invoke-virtual {v5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-nez v5, :cond_d

    :goto_7
    move v5, v2

    goto :goto_8

    :cond_d
    move v5, v1

    :goto_8
    if-eqz v6, :cond_e

    if-eqz v5, :cond_e

    goto :goto_a

    :cond_e
    :goto_9
    return v1

    :cond_f
    :goto_a
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_3

    :cond_10
    return v3
.end method

.method public final b(Landroid/view/View;Landroid/view/View;I)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p2, :cond_8

    .line 1
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-eqz p1, :cond_8

    invoke-virtual {p2}, Landroid/view/View;->isShown()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 4
    :cond_1
    instance-of p1, p2, Lcom/inmobi/media/b70;

    if-eqz p1, :cond_2

    move-object v1, p2

    check-cast v1, Lcom/inmobi/media/b70;

    :cond_2
    if-nez v1, :cond_3

    return v0

    .line 6
    :cond_3
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_5

    .line 7
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result p1

    if-gtz p1, :cond_5

    :cond_4
    return v0

    .line 11
    :cond_5
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 12
    invoke-virtual {v1, p1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_6

    return v0

    .line 17
    :cond_6
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-long v4, p1

    mul-long/2addr v2, v4

    iput-wide v2, p0, Lcom/inmobi/media/ph;->a:J

    .line 18
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result p1

    if-ne p1, p2, :cond_7

    .line 20
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    mul-int/2addr v2, p1

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/b70;->setConfiguredArea(J)V

    .line 22
    :cond_7
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getArea()I

    move-result p1

    if-lez p1, :cond_8

    iget-wide v2, p0, Lcom/inmobi/media/ph;->a:J

    const-wide/16 v4, 0x64

    mul-long/2addr v2, v4

    int-to-long v4, p3

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getConfiguredArea()J

    move-result-wide v6

    mul-long/2addr v6, v4

    cmp-long p1, v2, v6

    if-ltz p1, :cond_8

    return p2

    :cond_8
    :goto_1
    return v0
.end method
