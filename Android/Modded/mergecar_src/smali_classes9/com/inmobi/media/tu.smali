.class public final Lcom/inmobi/media/tu;
.super Lcom/inmobi/media/l7;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final h:Lcom/inmobi/media/uu;

.field public final i:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/fl0;Lcom/inmobi/media/il0;Lkotlinx/coroutines/flow/MutableStateFlow;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/inmobi/media/l7;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/fl0;Lcom/inmobi/media/il0;Lkotlinx/coroutines/flow/Flow;)V

    .line 2
    new-instance p1, Lcom/inmobi/media/ul0;

    .line 3
    iget p2, p3, Lcom/inmobi/media/il0;->b:I

    .line 4
    iget-object p3, p3, Lcom/inmobi/media/il0;->c:Lcom/inmobi/media/yd;

    .line 5
    invoke-direct {p1, p2, p3}, Lcom/inmobi/media/ul0;-><init>(ILcom/inmobi/media/yd;)V

    .line 9
    new-instance p2, Lcom/inmobi/media/uu;

    .line 10
    iget-object p3, p0, Lcom/inmobi/media/l7;->g:Lcom/inmobi/media/tx;

    .line 11
    iget-object p3, p3, Lcom/inmobi/media/tx;->c:Lcom/inmobi/media/qx;

    .line 12
    invoke-direct {p2, p1, p3}, Lcom/inmobi/media/uu;-><init>(Lcom/inmobi/media/ul0;Lcom/inmobi/media/qx;)V

    .line 13
    iput-object p2, p0, Lcom/inmobi/media/tu;->h:Lcom/inmobi/media/uu;

    .line 15
    new-instance p1, Lcom/inmobi/media/tu$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/tu$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/tu;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/tu;->i:Lkotlin/Lazy;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/tu;)Lcom/inmobi/media/ml0;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tu;->h:Lcom/inmobi/media/uu;

    .line 2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    new-instance v1, Lcom/inmobi/media/ml0;

    .line 105
    new-instance v2, Lcom/inmobi/media/d20;

    .line 106
    iget-object v3, p0, Lcom/inmobi/media/l7;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 107
    new-instance v4, Lcom/inmobi/media/f20;

    iget-object v5, p0, Lcom/inmobi/media/l7;->b:Lcom/inmobi/media/il0;

    .line 108
    iget v5, v5, Lcom/inmobi/media/il0;->a:I

    .line 109
    invoke-direct {v4, v5}, Lcom/inmobi/media/f20;-><init>(I)V

    .line 110
    invoke-direct {v2, v3, v4, v0}, Lcom/inmobi/media/d20;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/f20;Lcom/inmobi/media/yl0;)V

    .line 115
    new-instance v0, Lcom/inmobi/media/ol0;

    iget-object v3, p0, Lcom/inmobi/media/l7;->a:Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lcom/inmobi/media/l7;->b:Lcom/inmobi/media/il0;

    .line 116
    iget p0, p0, Lcom/inmobi/media/il0;->d:I

    .line 117
    invoke-direct {v0, v3, p0}, Lcom/inmobi/media/ol0;-><init>(Lkotlinx/coroutines/CoroutineScope;I)V

    .line 118
    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/ml0;-><init>(Lcom/inmobi/media/d20;Lcom/inmobi/media/ol0;)V

    return-object v1
.end method


# virtual methods
.method public final b()Lcom/inmobi/media/ml0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tu;->i:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/ml0;

    return-object v0
.end method
