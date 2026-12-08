.class public final Lcom/inmobi/media/ti;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/e6;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/vi;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/vi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/ti;->a:Lcom/inmobi/media/vi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ti;->a:Lcom/inmobi/media/vi;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/vi;->b:Landroidx/media3/common/Player;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->setVolume(F)V

    .line 3
    iget-object v1, v0, Lcom/inmobi/media/vi;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, v0, Lcom/inmobi/media/vi;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/inmobi/media/h6;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v5}, Lcom/inmobi/media/h6;-><init>(FZ)V

    invoke-static {v1, v3, v4}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 4
    iput-boolean v5, v0, Lcom/inmobi/media/vi;->e:Z

    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ti;->a:Lcom/inmobi/media/vi;

    invoke-virtual {v0}, Lcom/inmobi/media/vi;->a()V

    return-void
.end method
