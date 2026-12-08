.class public final Lcom/inmobi/media/vi;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Landroidx/media3/common/Player;

.field public final c:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final d:Lcom/inmobi/media/f6;

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/exoplayer/ExoPlayer;ZLkotlinx/coroutines/flow/MutableSharedFlow;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/vi;->b:Landroidx/media3/common/Player;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/vi;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 9
    new-instance p2, Lcom/inmobi/media/f6;

    invoke-direct {p2, p1}, Lcom/inmobi/media/f6;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/inmobi/media/vi;->d:Lcom/inmobi/media/f6;

    .line 10
    iput-boolean p4, p0, Lcom/inmobi/media/vi;->e:Z

    .line 11
    new-instance p1, Lcom/inmobi/media/ti;

    invoke-direct {p1, p0}, Lcom/inmobi/media/ti;-><init>(Lcom/inmobi/media/vi;)V

    .line 12
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p2, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/vi;->b:Landroidx/media3/common/Player;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setVolume(F)V

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/vi;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v2, p0, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/h6;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Lcom/inmobi/media/h6;-><init>(FZ)V

    invoke-static {v0, v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 3
    iput-boolean v4, p0, Lcom/inmobi/media/vi;->e:Z

    return-void
.end method
