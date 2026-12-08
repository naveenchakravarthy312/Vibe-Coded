.class public final Lcom/inmobi/media/hv;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/rv;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/rv;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/hv;->a:Lcom/inmobi/media/rv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/inmobi/media/ns;

    .line 2
    iget-object p2, p0, Lcom/inmobi/media/hv;->a:Lcom/inmobi/media/rv;

    .line 3
    iget-object p2, p2, Lcom/inmobi/media/rv;->d:Lcom/inmobi/media/k3;

    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Lcom/inmobi/media/bi0;

    invoke-virtual {p2, p1}, Lcom/inmobi/media/k3;->a(Lcom/inmobi/media/bi0;)V

    .line 5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
