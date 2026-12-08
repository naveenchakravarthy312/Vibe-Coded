.class public final Lcom/inmobi/media/al0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Landroid/media/MediaPlayer;

.field public final c:Lcom/inmobi/media/am;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final e:Ljava/util/ArrayList;

.field public final f:Lcom/inmobi/media/jw;

.field public g:Landroid/view/Surface;

.field public h:Lcom/inmobi/media/ua0;

.field public final i:Lcom/inmobi/media/hk0;

.field public final j:Lcom/inmobi/media/zk0;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/media/MediaPlayer;Landroid/widget/RelativeLayout;Lcom/inmobi/media/bk0;Lcom/inmobi/media/am;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/al0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/al0;->b:Landroid/media/MediaPlayer;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/al0;->c:Lcom/inmobi/media/am;

    .line 9
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/inmobi/media/al0;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/al0;->e:Ljava/util/ArrayList;

    .line 12
    new-instance v0, Lcom/inmobi/media/dd;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v1}, Lcom/inmobi/media/dd;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v1, Lcom/inmobi/media/jw;

    invoke-direct {v1, v0, p3, p2, p5}, Lcom/inmobi/media/jw;-><init>(Lcom/inmobi/media/dd;Landroid/widget/RelativeLayout;Landroid/media/MediaPlayer;Lcom/inmobi/media/am;)V

    iput-object v1, p0, Lcom/inmobi/media/al0;->f:Lcom/inmobi/media/jw;

    .line 23
    new-instance p2, Lcom/inmobi/media/hk0;

    .line 24
    iget-object p3, p4, Lcom/inmobi/media/bk0;->e:Lcom/inmobi/media/tl0;

    .line 25
    invoke-direct {p2, p1, v0, p3}, Lcom/inmobi/media/hk0;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/dd;Lcom/inmobi/media/tl0;)V

    iput-object p2, p0, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 37
    new-instance p1, Lcom/inmobi/media/zk0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/zk0;-><init>(Lcom/inmobi/media/al0;)V

    iput-object p1, p0, Lcom/inmobi/media/al0;->j:Lcom/inmobi/media/zk0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/inmobi/media/al0;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 6
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/d20;

    .line 7
    iget-object v1, v0, Lcom/inmobi/media/d20;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    .line 8
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 9
    invoke-virtual {v0}, Lcom/inmobi/media/d20;->a()V

    return-void

    .line 10
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 12
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/d20;

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 14
    sget-object v2, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 15
    invoke-virtual {v0}, Lcom/inmobi/media/d20;->b()V

    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/al0;->e:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/inmobi/media/kc;->a(Ljava/util/List;)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/al0;->f:Lcom/inmobi/media/jw;

    const/4 v1, 0x0

    .line 3
    iput-object v1, v0, Lcom/inmobi/media/jw;->e:Lcom/inmobi/media/ta0;

    .line 4
    iget-object v2, v0, Lcom/inmobi/media/jw;->a:Lcom/inmobi/media/dd;

    invoke-virtual {v2, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/jw;->c:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/al0;->i:Lcom/inmobi/media/hk0;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    .line 8
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/d20;

    .line 9
    invoke-virtual {v0}, Lcom/inmobi/media/d20;->b()V

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 11
    :cond_0
    iput-object v1, p0, Lcom/inmobi/media/al0;->g:Landroid/view/Surface;

    .line 12
    iput-object v1, p0, Lcom/inmobi/media/al0;->h:Lcom/inmobi/media/ua0;

    return-void
.end method
