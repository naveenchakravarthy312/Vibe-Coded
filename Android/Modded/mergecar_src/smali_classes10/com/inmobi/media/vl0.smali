.class public final Lcom/inmobi/media/vl0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/yl0;


# instance fields
.field public final a:Lcom/inmobi/media/ul0;

.field public final b:Lcom/inmobi/media/m90;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ul0;Lcom/inmobi/media/m90;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/vl0;->a:Lcom/inmobi/media/ul0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/vl0;->b:Lcom/inmobi/media/m90;

    return-void
.end method


# virtual methods
.method public final isVisible()Lcom/inmobi/media/xl0;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/vl0;->b:Lcom/inmobi/media/m90;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/m90;->a:Lcom/inmobi/media/dd;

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

    .line 12
    :cond_0
    iget-object v2, p0, Lcom/inmobi/media/vl0;->a:Lcom/inmobi/media/ul0;

    .line 13
    iget v3, v2, Lcom/inmobi/media/ul0;->a:I

    .line 14
    iget-object v2, v2, Lcom/inmobi/media/ul0;->b:Lcom/inmobi/media/yd;

    .line 15
    invoke-static {v0, v1, v3, v2}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILcom/inmobi/media/yd;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 23
    iget-object v2, p0, Lcom/inmobi/media/vl0;->a:Lcom/inmobi/media/ul0;

    .line 24
    iget v2, v2, Lcom/inmobi/media/ul0;->a:I

    .line 25
    iget-object v3, p0, Lcom/inmobi/media/vl0;->b:Lcom/inmobi/media/m90;

    .line 26
    iget-object v3, v3, Lcom/inmobi/media/m90;->b:Ljava/util/List;

    .line 27
    invoke-static {v0, v1, v2, v3}, Lcom/inmobi/media/fm0;->a(Landroid/view/View;Landroid/graphics/Rect;ILjava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 34
    sget-object v0, Lcom/inmobi/media/xl0;->b:Lcom/inmobi/media/xl0;

    return-object v0

    :cond_1
    sget-object v0, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    return-object v0
.end method
