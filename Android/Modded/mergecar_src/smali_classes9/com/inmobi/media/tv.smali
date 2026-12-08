.class public final Lcom/inmobi/media/tv;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/ek;


# instance fields
.field public final a:Lcom/inmobi/media/ek;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/gs;Lkotlinx/coroutines/flow/MutableStateFlow;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    instance-of v0, p2, Lcom/inmobi/media/je;

    if-eqz v0, :cond_0

    .line 3
    new-instance v0, Lcom/inmobi/media/sv;

    check-cast p2, Lcom/inmobi/media/je;

    invoke-direct {v0, p1, p2, p3}, Lcom/inmobi/media/sv;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/je;Lkotlinx/coroutines/flow/Flow;)V

    goto :goto_0

    .line 6
    :cond_0
    instance-of p1, p2, Lcom/inmobi/media/yj0;

    if-eqz p1, :cond_1

    .line 7
    new-instance v0, Lcom/inmobi/media/xv;

    check-cast p2, Lcom/inmobi/media/yj0;

    invoke-direct {v0, p2}, Lcom/inmobi/media/xv;-><init>(Lcom/inmobi/media/yj0;)V

    .line 8
    :goto_0
    iput-object v0, p0, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    return-void

    .line 9
    :cond_1
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final a()Lkotlinx/coroutines/flow/Flow;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    invoke-interface {v0}, Lcom/inmobi/media/ek;->a()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    return-object v0
.end method

.method public final destroy()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tv;->a:Lcom/inmobi/media/ek;

    invoke-interface {v0}, Lcom/inmobi/media/ek;->destroy()V

    return-void
.end method
