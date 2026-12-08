.class public final Lcom/inmobi/media/rj;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Landroidx/media3/common/Player;

.field public final c:Ljava/util/ArrayList;

.field public final d:Lcom/inmobi/media/si;

.field public e:Landroid/view/Surface;

.field public f:Lcom/inmobi/media/ua0;

.field public g:Z

.field public final h:Lcom/inmobi/media/qj;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/exoplayer/ExoPlayer;Lcom/inmobi/media/aj;Lcom/inmobi/media/am;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/rj;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/rj;->b:Landroidx/media3/common/Player;

    .line 8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/rj;->c:Ljava/util/ArrayList;

    .line 10
    new-instance p1, Lcom/inmobi/media/dd;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, v0}, Lcom/inmobi/media/dd;-><init>(Landroid/content/Context;)V

    .line 11
    new-instance v0, Lcom/inmobi/media/si;

    invoke-direct {v0, p1, p3, p2, p4}, Lcom/inmobi/media/si;-><init>(Lcom/inmobi/media/dd;Lcom/inmobi/media/aj;Landroidx/media3/common/Player;Lcom/inmobi/media/am;)V

    iput-object v0, p0, Lcom/inmobi/media/rj;->d:Lcom/inmobi/media/si;

    .line 28
    new-instance p1, Lcom/inmobi/media/qj;

    invoke-direct {p1, p0}, Lcom/inmobi/media/qj;-><init>(Lcom/inmobi/media/rj;)V

    iput-object p1, p0, Lcom/inmobi/media/rj;->h:Lcom/inmobi/media/qj;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/rj;->c:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/rj;->d:Lcom/inmobi/media/si;

    const/4 v1, 0x0

    .line 3
    iput-object v1, v0, Lcom/inmobi/media/si;->e:Lcom/inmobi/media/ta0;

    .line 4
    iput-object v1, v0, Lcom/inmobi/media/si;->f:Lcom/inmobi/media/rz;

    .line 5
    iget-object v2, v0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    invoke-virtual {v2, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/si;->a:Lcom/inmobi/media/dd;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/dd;->setOnPositionChangeListener(Lcom/inmobi/media/rz;)V

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 8
    :cond_0
    iput-object v1, p0, Lcom/inmobi/media/rj;->e:Landroid/view/Surface;

    .line 9
    iput-object v1, p0, Lcom/inmobi/media/rj;->f:Lcom/inmobi/media/ua0;

    return-void
.end method
