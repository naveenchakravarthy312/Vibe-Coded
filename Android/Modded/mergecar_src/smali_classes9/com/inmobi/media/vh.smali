.class public final Lcom/inmobi/media/vh;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/qi;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/vh;->a:Lcom/inmobi/media/qi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/inmobi/media/bi0;

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/vh;->a:Lcom/inmobi/media/qi;

    .line 3
    iget-object p2, p1, Lcom/inmobi/media/qi;->x:Lcom/inmobi/media/vf;

    .line 4
    invoke-virtual {p2}, Lcom/inmobi/media/vf;->a()V

    .line 5
    sget-object p2, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/qi;->j:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
