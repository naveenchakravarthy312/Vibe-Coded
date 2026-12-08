.class public final Lcom/inmobi/media/f7;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/l7;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/l7;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/f7;->a:Lcom/inmobi/media/l7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Window Lifecycle Observer Callback "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    iget-object p2, p0, Lcom/inmobi/media/f7;->a:Lcom/inmobi/media/l7;

    .line 4
    iget-object p2, p2, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/f7;->a:Lcom/inmobi/media/l7;

    .line 7
    iget-object p2, p1, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 8
    invoke-virtual {p1}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object p1

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 10
    iget-object p2, p1, Lcom/inmobi/media/d20;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 11
    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 12
    invoke-virtual {p1}, Lcom/inmobi/media/d20;->a()V

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {p1}, Lcom/inmobi/media/l7;->b()Lcom/inmobi/media/ml0;

    move-result-object p1

    .line 14
    iget-object p1, p1, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 15
    iget-object p2, p1, Lcom/inmobi/media/d20;->b:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v0, Lcom/inmobi/media/xl0;->a:Lcom/inmobi/media/xl0;

    invoke-interface {p2, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 16
    invoke-virtual {p1}, Lcom/inmobi/media/d20;->b()V

    .line 17
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/f7;->a:Lcom/inmobi/media/l7;

    .line 18
    iget-object p2, p1, Lcom/inmobi/media/l7;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    .line 21
    iget-object p1, p1, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    if-eqz p2, :cond_1

    .line 22
    invoke-virtual {p1}, Lcom/inmobi/media/tx;->a()V

    goto :goto_1

    .line 24
    :cond_1
    invoke-virtual {p1}, Lcom/inmobi/media/tx;->b()V

    .line 25
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
