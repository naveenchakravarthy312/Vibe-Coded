.class public final Lcom/inmobi/media/uu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/yl0;


# instance fields
.field public final a:Lcom/inmobi/media/ul0;

.field public final b:Lcom/inmobi/media/qx;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ul0;Lcom/inmobi/media/qx;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/uu;->a:Lcom/inmobi/media/ul0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/uu;->b:Lcom/inmobi/media/qx;

    return-void
.end method


# virtual methods
.method public final isVisible()Lcom/inmobi/media/xl0;
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/uu;->b:Lcom/inmobi/media/qx;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/qx;->a:Landroid/view/View;

    .line 3
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 5
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 6
    sget-object v0, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    return-object v0

    .line 7
    :cond_0
    iget-object v2, p0, Lcom/inmobi/media/uu;->b:Lcom/inmobi/media/qx;

    .line 8
    iget-object v3, v2, Lcom/inmobi/media/qx;->e:Lcom/inmobi/media/ux;

    .line 9
    iget-object v4, v3, Lcom/inmobi/media/ux;->b:Lcom/inmobi/media/hl0;

    .line 10
    iget-boolean v4, v4, Lcom/inmobi/media/hl0;->a:Z

    if-nez v4, :cond_1

    .line 11
    iget-object v4, v3, Lcom/inmobi/media/ux;->a:Lcom/inmobi/media/hl0;

    .line 12
    iget-boolean v4, v4, Lcom/inmobi/media/hl0;->a:Z

    if-nez v4, :cond_1

    goto :goto_3

    .line 13
    :cond_1
    iget-object v4, v3, Lcom/inmobi/media/ux;->a:Lcom/inmobi/media/hl0;

    .line 14
    iget-object v2, v2, Lcom/inmobi/media/qx;->b:Landroid/widget/ImageView;

    .line 15
    iget-boolean v5, v4, Lcom/inmobi/media/hl0;->a:Z

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    if-eqz v2, :cond_3

    .line 16
    iget-boolean v5, v4, Lcom/inmobi/media/hl0;->b:Z

    if-nez v5, :cond_2

    goto :goto_0

    .line 17
    :cond_2
    iget-object v4, v4, Lcom/inmobi/media/hl0;->c:Lcom/inmobi/media/yd;

    .line 18
    invoke-static {v2, v4}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Lcom/inmobi/media/yd;)Z

    move-result v2

    goto :goto_1

    :cond_3
    :goto_0
    move v2, v6

    :goto_1
    if-eqz v2, :cond_4

    goto :goto_3

    .line 19
    :cond_4
    iget-object v2, v3, Lcom/inmobi/media/ux;->b:Lcom/inmobi/media/hl0;

    .line 20
    iget-object v3, p0, Lcom/inmobi/media/uu;->b:Lcom/inmobi/media/qx;

    .line 21
    iget-object v3, v3, Lcom/inmobi/media/qx;->c:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 22
    iget-boolean v4, v2, Lcom/inmobi/media/hl0;->a:Z

    if-eqz v4, :cond_7

    if-eqz v3, :cond_6

    .line 23
    iget-boolean v4, v2, Lcom/inmobi/media/hl0;->b:Z

    if-nez v4, :cond_5

    goto :goto_2

    .line 24
    :cond_5
    iget-object v2, v2, Lcom/inmobi/media/hl0;->c:Lcom/inmobi/media/yd;

    .line 25
    invoke-static {v3, v2}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Lcom/inmobi/media/yd;)Z

    move-result v6

    :cond_6
    :goto_2
    if-eqz v6, :cond_7

    .line 26
    :goto_3
    iget-object v2, p0, Lcom/inmobi/media/uu;->a:Lcom/inmobi/media/ul0;

    .line 27
    iget v3, v2, Lcom/inmobi/media/ul0;->a:I

    .line 28
    iget-object v2, v2, Lcom/inmobi/media/ul0;->b:Lcom/inmobi/media/yd;

    .line 29
    invoke-static {v0, v1, v3, v2}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILcom/inmobi/media/yd;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 37
    iget-object v2, p0, Lcom/inmobi/media/uu;->a:Lcom/inmobi/media/ul0;

    .line 38
    iget v2, v2, Lcom/inmobi/media/ul0;->a:I

    .line 39
    iget-object v3, p0, Lcom/inmobi/media/uu;->b:Lcom/inmobi/media/qx;

    .line 40
    iget-object v3, v3, Lcom/inmobi/media/qx;->d:Ljava/util/List;

    .line 41
    invoke-static {v0, v1, v2, v3}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 48
    sget-object v0, Lcom/inmobi/media/xl0;->b:Lcom/inmobi/media/xl0;

    return-object v0

    :cond_7
    sget-object v0, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    return-object v0
.end method
