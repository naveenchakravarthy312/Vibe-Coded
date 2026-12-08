.class public final Lcom/inmobi/media/uv;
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
    iput-object p1, p0, Lcom/inmobi/media/uv;->a:Lcom/inmobi/media/ul0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/uv;->b:Lcom/inmobi/media/qx;

    return-void
.end method


# virtual methods
.method public final isVisible()Lcom/inmobi/media/xl0;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/uv;->b:Lcom/inmobi/media/qx;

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
    iget-object v2, p0, Lcom/inmobi/media/uv;->b:Lcom/inmobi/media/qx;

    .line 8
    iget-object v3, v2, Lcom/inmobi/media/qx;->e:Lcom/inmobi/media/ux;

    .line 9
    iget-object v4, v3, Lcom/inmobi/media/ux;->b:Lcom/inmobi/media/hl0;

    .line 10
    iget-boolean v5, v4, Lcom/inmobi/media/hl0;->a:Z

    if-eqz v5, :cond_2

    .line 11
    iget-object v2, v2, Lcom/inmobi/media/qx;->c:Lcom/inmobi/media/ads/nativeAd/MediaView;

    if-eqz v2, :cond_4

    .line 12
    iget-boolean v3, v4, Lcom/inmobi/media/hl0;->b:Z

    if-nez v3, :cond_1

    goto :goto_0

    .line 13
    :cond_1
    iget-object v3, v4, Lcom/inmobi/media/hl0;->c:Lcom/inmobi/media/yd;

    .line 14
    invoke-static {v2, v3}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Lcom/inmobi/media/yd;)Z

    move-result v2

    goto :goto_1

    .line 15
    :cond_2
    iget-object v3, v3, Lcom/inmobi/media/ux;->a:Lcom/inmobi/media/hl0;

    .line 16
    iget-boolean v4, v3, Lcom/inmobi/media/hl0;->a:Z

    if-eqz v4, :cond_5

    .line 17
    iget-object v2, v2, Lcom/inmobi/media/qx;->b:Landroid/widget/ImageView;

    if-eqz v2, :cond_4

    .line 18
    iget-boolean v4, v3, Lcom/inmobi/media/hl0;->b:Z

    if-nez v4, :cond_3

    goto :goto_0

    .line 19
    :cond_3
    iget-object v3, v3, Lcom/inmobi/media/hl0;->c:Lcom/inmobi/media/yd;

    .line 20
    invoke-static {v2, v3}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Lcom/inmobi/media/yd;)Z

    move-result v2

    goto :goto_1

    :cond_4
    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_5
    const/4 v2, 0x1

    :goto_1
    if-eqz v2, :cond_6

    .line 21
    iget-object v2, p0, Lcom/inmobi/media/uv;->a:Lcom/inmobi/media/ul0;

    .line 22
    iget v3, v2, Lcom/inmobi/media/ul0;->a:I

    .line 23
    iget-object v2, v2, Lcom/inmobi/media/ul0;->b:Lcom/inmobi/media/yd;

    .line 24
    invoke-static {v0, v1, v3, v2}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILcom/inmobi/media/yd;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 32
    iget-object v2, p0, Lcom/inmobi/media/uv;->a:Lcom/inmobi/media/ul0;

    .line 33
    iget v2, v2, Lcom/inmobi/media/ul0;->a:I

    .line 34
    iget-object v3, p0, Lcom/inmobi/media/uv;->b:Lcom/inmobi/media/qx;

    .line 35
    iget-object v3, v3, Lcom/inmobi/media/qx;->d:Ljava/util/List;

    .line 36
    invoke-static {v0, v1, v2, v3}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 43
    sget-object v0, Lcom/inmobi/media/xl0;->b:Lcom/inmobi/media/xl0;

    return-object v0

    :cond_6
    sget-object v0, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    return-object v0
.end method
