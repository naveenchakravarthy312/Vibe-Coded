.class public final Lcom/inmobi/media/iw;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/jw;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/jw;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/iw;->a:Lcom/inmobi/media/jw;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p2, p0, Lcom/inmobi/media/iw;->a:Lcom/inmobi/media/jw;

    .line 2
    iget-object p2, p2, Lcom/inmobi/media/jw;->e:Lcom/inmobi/media/ta0;

    if-eqz p2, :cond_0

    .line 3
    invoke-interface {p2, p1}, Lcom/inmobi/media/ta0;->a(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    return-void
.end method

.method public final onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/iw;->a:Lcom/inmobi/media/jw;

    .line 2
    iget-object p1, p1, Lcom/inmobi/media/jw;->e:Lcom/inmobi/media/ta0;

    if-eqz p1, :cond_0

    .line 3
    invoke-interface {p1}, Lcom/inmobi/media/ta0;->a()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public final onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method
