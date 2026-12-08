.class public final Lcom/inmobi/media/qj;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ta0;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/rj;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/rj;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    .line 10
    invoke-interface {v0}, Landroidx/media3/common/Player;->clearVideoSurface()V

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    const/4 v1, 0x0

    .line 13
    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setVideoSurface(Landroid/view/Surface;)V

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v0, :cond_0

    .line 16
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 17
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 18
    iput-object v1, v0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    return-void
.end method

.method public final a(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object p1, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 2
    iget-object v1, p1, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 4
    :cond_0
    iput-object v0, p1, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/qj;->a:Lcom/inmobi/media/rj;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/rj;->f:Lcom/inmobi/media/ua0;

    if-eqz p1, :cond_1

    .line 7
    invoke-interface {p1}, Lcom/inmobi/media/ua0;->b()V

    :cond_1
    return-void
.end method
