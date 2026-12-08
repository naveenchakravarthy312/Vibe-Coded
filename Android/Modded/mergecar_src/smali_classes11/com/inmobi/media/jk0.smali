.class public final Lcom/inmobi/media/jk0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/mk0;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/mk0;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/jk0;->a:Lcom/inmobi/media/mk0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    .line 1
    check-cast p1, Lcom/inmobi/media/bi0;

    .line 2
    iget-object p2, p0, Lcom/inmobi/media/jk0;->a:Lcom/inmobi/media/mk0;

    .line 3
    instance-of v0, p1, Lcom/inmobi/media/vk0;

    if-eqz v0, :cond_0

    .line 4
    iget-object p1, p2, Lcom/inmobi/media/mk0;->e:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_3

    const/4 p2, 0x0

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 8
    :cond_0
    instance-of v0, p1, Lcom/inmobi/media/ik0;

    if-eqz v0, :cond_1

    .line 9
    check-cast p1, Lcom/inmobi/media/ik0;

    .line 10
    iget p1, p1, Lcom/inmobi/media/ik0;->b:I

    .line 11
    iget-object v0, p2, Lcom/inmobi/media/mk0;->e:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_3

    .line 12
    iget-object v1, p2, Lcom/inmobi/media/mk0;->f:Lkotlinx/coroutines/Job;

    invoke-static {v1}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 14
    iget-object v1, p2, Lcom/inmobi/media/mk0;->a:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/inmobi/media/lk0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, p2, p1, v3}, Lcom/inmobi/media/lk0;-><init>(Landroid/widget/ProgressBar;Lcom/inmobi/media/mk0;ILkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p2, Lcom/inmobi/media/mk0;->f:Lkotlinx/coroutines/Job;

    goto :goto_0

    .line 15
    :cond_1
    instance-of p1, p1, Lcom/inmobi/media/zh0;

    if-eqz p1, :cond_2

    .line 16
    iget-object p1, p2, Lcom/inmobi/media/mk0;->c:Lcom/inmobi/media/p20;

    .line 17
    iget-boolean p1, p1, Lcom/inmobi/media/p20;->b:Z

    if-eqz p1, :cond_3

    .line 18
    iget-object p1, p2, Lcom/inmobi/media/mk0;->e:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_3

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 19
    :cond_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    :cond_3
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
