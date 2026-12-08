.class public final Lcom/inmobi/media/zk0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ta0;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/al0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/al0;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    if-eqz v0, :cond_0

    .line 12
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 13
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    const/4 v1, 0x0

    .line 14
    iput-object v1, v0, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/al0;->b:Landroid/media/MediaPlayer;

    .line 16
    :try_start_0
    invoke-static {v0, v1}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerSetSurface(Landroid/media/MediaPlayer;Landroid/view/Surface;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    :catch_0
    iget-object v0, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 18
    invoke-virtual {v0}, Lcom/inmobi/media/al0;->a()V

    return-void
.end method

.method public final a(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object p1, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 2
    iput-object v0, p1, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/al0;->b:Landroid/media/MediaPlayer;

    .line 4
    :try_start_0
    invoke-static {p1, v0}, Lcom/safedk/android/internal/partials/InMobiVideoBridge;->MediaPlayerSetSurface(Landroid/media/MediaPlayer;Landroid/view/Surface;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    :catch_0
    iget-object p1, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/al0;->a()V

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/zk0;->a:Lcom/inmobi/media/al0;

    .line 8
    iget-object p1, p1, Lcom/inmobi/media/al0;->h:Lcom/inmobi/media/ua0;

    if-eqz p1, :cond_0

    .line 9
    invoke-interface {p1}, Lcom/inmobi/media/ua0;->b()V

    :cond_0
    return-void
.end method
