.class public final Lcom/inmobi/media/ml0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/d20;

.field public final b:Lcom/inmobi/media/ol0;

.field public final c:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final d:Lcom/inmobi/media/nl0;

.field public e:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/d20;Lcom/inmobi/media/ol0;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/ml0;->a:Lcom/inmobi/media/d20;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/ml0;->b:Lcom/inmobi/media/ol0;

    const/4 p1, 0x0

    const/4 p2, 0x6

    const/4 v0, 0x0

    .line 6
    invoke-static {v0, v0, p1, p2, p1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/ml0;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 7
    new-instance p1, Lcom/inmobi/media/nl0;

    invoke-direct {p1}, Lcom/inmobi/media/nl0;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/ml0;->d:Lcom/inmobi/media/nl0;

    return-void
.end method
