.class public final Lcom/inmobi/media/si;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/dd;

.field public final b:Lcom/inmobi/media/aj;

.field public final c:Landroidx/media3/common/Player;

.field public final d:Lcom/inmobi/media/am;

.field public e:Lcom/inmobi/media/ta0;

.field public f:Lcom/inmobi/media/rz;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/dd;Lcom/inmobi/media/aj;Landroidx/media3/common/Player;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/si;->b:Lcom/inmobi/media/aj;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/si;->c:Landroidx/media3/common/Player;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/si;->d:Lcom/inmobi/media/am;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/si;->d:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Video Size Changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " x "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string p2, "HtmlPlayerTextureManager"

    invoke-virtual {v0, p2, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/si;->c:Landroidx/media3/common/Player;

    invoke-interface {p1}, Landroidx/media3/common/Player;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object p1

    iget p1, p1, Landroidx/media3/common/VideoSize;->width:I

    .line 3
    iget-object p2, p0, Lcom/inmobi/media/si;->c:Landroidx/media3/common/Player;

    invoke-interface {p2}, Landroidx/media3/common/Player;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object p2

    iget p2, p2, Landroidx/media3/common/VideoSize;->height:I

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    if-nez p2, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    .line 9
    invoke-virtual {v0, p1}, Lcom/inmobi/media/dd;->setAspectRatio(F)V

    return-void

    :cond_1
    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 11
    invoke-virtual {v0, p1}, Lcom/inmobi/media/dd;->setAspectRatio(F)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/ta0;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    iput-object p1, p0, Lcom/inmobi/media/si;->e:Lcom/inmobi/media/ta0;

    .line 13
    iget-object p1, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    iget-object v0, p0, Lcom/inmobi/media/si;->f:Lcom/inmobi/media/rz;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/dd;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 15
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x11

    .line 19
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 21
    iget-object v0, p0, Lcom/inmobi/media/si;->b:Lcom/inmobi/media/aj;

    iget-object v1, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    invoke-virtual {v0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 22
    iget-object p1, p0, Lcom/inmobi/media/si;->c:Landroidx/media3/common/Player;

    invoke-interface {p1}, Landroidx/media3/common/Player;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object p1

    iget p1, p1, Landroidx/media3/common/VideoSize;->width:I

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/si;->c:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object v0

    iget v0, v0, Landroidx/media3/common/VideoSize;->height:I

    .line 28
    iget-object v1, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    if-nez v0, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 29
    invoke-virtual {v1, p1}, Lcom/inmobi/media/dd;->setAspectRatio(F)V

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 31
    invoke-virtual {v1, p1}, Lcom/inmobi/media/dd;->setAspectRatio(F)V

    .line 32
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    new-instance v0, Lcom/inmobi/media/ri;

    invoke-direct {v0, p0}, Lcom/inmobi/media/ri;-><init>(Lcom/inmobi/media/si;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-void
.end method
