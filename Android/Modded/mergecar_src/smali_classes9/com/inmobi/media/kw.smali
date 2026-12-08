.class public final Lcom/inmobi/media/kw;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/e6;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/pw;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/pw;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/kw;->a:Lcom/inmobi/media/pw;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/kw;->a:Lcom/inmobi/media/pw;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/pw;->c:Landroid/media/MediaPlayer;

    const/high16 v2, 0x3f800000    # 1.0f

    .line 3
    :try_start_0
    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    :catch_0
    iget-object v1, v0, Lcom/inmobi/media/pw;->k:Lcom/inmobi/media/fd;

    iget-object v3, v0, Lcom/inmobi/media/pw;->j:Lcom/inmobi/media/fd;

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/pw;->a(Lcom/inmobi/media/fd;Lcom/inmobi/media/fd;)V

    .line 5
    iget-object v1, v0, Lcom/inmobi/media/pw;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, v0, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/inmobi/media/h6;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v5}, Lcom/inmobi/media/h6;-><init>(FZ)V

    invoke-static {v1, v3, v4}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 6
    iput-boolean v5, v0, Lcom/inmobi/media/pw;->i:Z

    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/kw;->a:Lcom/inmobi/media/pw;

    .line 2
    invoke-virtual {v0}, Lcom/inmobi/media/pw;->a()V

    return-void
.end method
