.class public final Lcom/inmobi/media/hk0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/CoroutineScope;

.field public final b:Lcom/inmobi/media/dd;

.field public final c:Lcom/inmobi/media/tl0;

.field public final d:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/dd;Lcom/inmobi/media/tl0;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/hk0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/hk0;->b:Lcom/inmobi/media/dd;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/hk0;->c:Lcom/inmobi/media/tl0;

    .line 13
    new-instance p1, Lcom/inmobi/media/hk0$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/hk0$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/hk0;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/hk0;->d:Lkotlin/Lazy;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/hk0;)Lcom/inmobi/media/d20;
    .locals 5

    .line 1
    new-instance v0, Lcom/inmobi/media/vl0;

    .line 2
    new-instance v1, Lcom/inmobi/media/ul0;

    iget-object v2, p0, Lcom/inmobi/media/hk0;->c:Lcom/inmobi/media/tl0;

    .line 3
    iget v3, v2, Lcom/inmobi/media/tl0;->a:I

    .line 4
    iget-object v2, v2, Lcom/inmobi/media/tl0;->c:Lcom/inmobi/media/yd;

    .line 5
    invoke-direct {v1, v3, v2}, Lcom/inmobi/media/ul0;-><init>(ILcom/inmobi/media/yd;)V

    .line 6
    new-instance v2, Lcom/inmobi/media/m90;

    iget-object v3, p0, Lcom/inmobi/media/hk0;->b:Lcom/inmobi/media/dd;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/m90;-><init>(Lcom/inmobi/media/dd;Ljava/util/List;)V

    .line 7
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/vl0;-><init>(Lcom/inmobi/media/ul0;Lcom/inmobi/media/m90;)V

    .line 11
    new-instance v1, Lcom/inmobi/media/d20;

    .line 12
    iget-object v2, p0, Lcom/inmobi/media/hk0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 13
    new-instance v3, Lcom/inmobi/media/f20;

    iget-object p0, p0, Lcom/inmobi/media/hk0;->c:Lcom/inmobi/media/tl0;

    .line 14
    iget p0, p0, Lcom/inmobi/media/tl0;->b:I

    .line 15
    invoke-direct {v3, p0}, Lcom/inmobi/media/f20;-><init>(I)V

    .line 16
    invoke-direct {v1, v2, v3, v0}, Lcom/inmobi/media/d20;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/f20;Lcom/inmobi/media/yl0;)V

    return-object v1
.end method
