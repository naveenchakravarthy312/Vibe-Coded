.class public final Lcom/inmobi/media/id0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/id0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/id0;

    invoke-direct {v0}, Lcom/inmobi/media/id0;-><init>()V

    sput-object v0, Lcom/inmobi/media/id0;->a:Lcom/inmobi/media/id0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/inmobi/media/mb0;Lcom/inmobi/media/sb0;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 9

    move-object/from16 v3, p8

    instance-of v4, v3, Lcom/inmobi/media/gd0;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lcom/inmobi/media/gd0;

    iget v5, v4, Lcom/inmobi/media/gd0;->i:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/inmobi/media/gd0;->i:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/inmobi/media/gd0;

    invoke-direct {v4, p0, v3}, Lcom/inmobi/media/gd0;-><init>(Lcom/inmobi/media/id0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v3, v4, Lcom/inmobi/media/gd0;->g:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 1
    iget v6, v4, Lcom/inmobi/media/gd0;->i:I

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v7, :cond_1

    iget-object v0, v4, Lcom/inmobi/media/gd0;->f:Ljava/util/ArrayList;

    iget-object v1, v4, Lcom/inmobi/media/gd0;->e:Lkotlin/jvm/functions/Function2;

    iget-object v2, v4, Lcom/inmobi/media/gd0;->d:Lcom/inmobi/media/hm0;

    iget-object v5, v4, Lcom/inmobi/media/gd0;->c:Lcom/inmobi/media/wc0;

    iget-object v6, v4, Lcom/inmobi/media/gd0;->b:Lcom/inmobi/media/sb0;

    iget-object v4, v4, Lcom/inmobi/media/gd0;->a:Landroid/content/Context;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v1

    move-object v3, v5

    move-object v1, v0

    move-object v0, v4

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    if-nez p2, :cond_3

    .line 12
    new-instance v0, Lcom/inmobi/media/n20;

    const/16 v1, 0x9dc

    invoke-direct {v0, v1}, Lcom/inmobi/media/n20;-><init>(S)V

    return-object v0

    .line 15
    :cond_3
    new-instance v3, Lcom/inmobi/media/xb0;

    invoke-direct {v3, p3, p4}, Lcom/inmobi/media/xb0;-><init>(Lcom/inmobi/media/sb0;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;)V

    invoke-virtual {v3, p2}, Lcom/inmobi/media/xb0;->a(Lcom/inmobi/media/mb0;)Ljava/util/ArrayList;

    move-result-object v1

    .line 16
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 18
    new-instance v0, Lcom/inmobi/media/n20;

    const/16 v1, 0x9d1

    invoke-direct {v0, v1}, Lcom/inmobi/media/n20;-><init>(S)V

    return-object v0

    .line 21
    :cond_4
    invoke-virtual {p4}, Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;->hasValidPushUrl()Z

    move-result v3

    if-nez v3, :cond_5

    .line 23
    new-instance v0, Lcom/inmobi/media/n20;

    const/16 v1, 0x9dd

    invoke-direct {v0, v1}, Lcom/inmobi/media/n20;-><init>(S)V

    return-object v0

    .line 26
    :cond_5
    iput-object p1, v4, Lcom/inmobi/media/gd0;->a:Landroid/content/Context;

    iput-object p3, v4, Lcom/inmobi/media/gd0;->b:Lcom/inmobi/media/sb0;

    move-object v3, p5

    iput-object v3, v4, Lcom/inmobi/media/gd0;->c:Lcom/inmobi/media/wc0;

    move-object v6, p6

    iput-object v6, v4, Lcom/inmobi/media/gd0;->d:Lcom/inmobi/media/hm0;

    move-object/from16 v8, p7

    iput-object v8, v4, Lcom/inmobi/media/gd0;->e:Lkotlin/jvm/functions/Function2;

    iput-object v1, v4, Lcom/inmobi/media/gd0;->f:Ljava/util/ArrayList;

    iput v7, v4, Lcom/inmobi/media/gd0;->i:I

    invoke-virtual {p0, p1, p3, v1, v4}, Lcom/inmobi/media/id0;->a(Landroid/content/Context;Lcom/inmobi/media/sb0;Ljava/util/ArrayList;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_6

    return-object v5

    :cond_6
    move-object v0, p1

    move-object v2, v6

    move-object v6, p3

    .line 28
    :goto_1
    new-instance v4, Lcom/inmobi/media/fd0;

    move-object p2, v0

    move-object/from16 p7, v1

    move-object p5, v2

    move-object p4, v3

    move-object p1, v4

    move-object p3, v6

    move-object p6, v8

    invoke-direct/range {p1 .. p7}, Lcom/inmobi/media/fd0;-><init>(Landroid/content/Context;Lcom/inmobi/media/sb0;Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Lkotlin/jvm/functions/Function2;Ljava/util/List;)V

    move-object v0, p1

    .line 36
    new-instance v1, Lcom/inmobi/media/m20;

    invoke-direct {v1, v0}, Lcom/inmobi/media/m20;-><init>(Lcom/inmobi/media/fd0;)V

    return-object v1
.end method

.method public final a(Landroid/content/Context;Lcom/inmobi/media/sb0;Ljava/util/ArrayList;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p4, Lcom/inmobi/media/hd0;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/inmobi/media/hd0;

    iget v1, v0, Lcom/inmobi/media/hd0;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/hd0;->f:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/hd0;

    invoke-direct {v0, p0, p4}, Lcom/inmobi/media/hd0;-><init>(Lcom/inmobi/media/id0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p4, v0, Lcom/inmobi/media/hd0;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 37
    iget v2, v0, Lcom/inmobi/media/hd0;->f:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/hd0;->c:Ljava/util/Iterator;

    iget-object p2, v0, Lcom/inmobi/media/hd0;->b:Lcom/inmobi/media/sb0;

    iget-object p3, v0, Lcom/inmobi/media/hd0;->a:Landroid/content/Context;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, p3

    move-object p3, p2

    move-object p2, v6

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 53
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move-object v6, p2

    move-object p2, p1

    move-object p1, p3

    move-object p3, v6

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/inmobi/media/gc0;

    .line 54
    iget-object v2, p4, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 55
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    iget-object v4, p3, Lcom/inmobi/media/sb0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/qb0;

    .line 57
    instance-of v4, v2, Lcom/inmobi/media/vb0;

    if-eqz v4, :cond_4

    check-cast v2, Lcom/inmobi/media/vb0;

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_5

    goto :goto_1

    .line 61
    :cond_5
    new-instance v4, Lcom/inmobi/media/rb0;

    .line 62
    iget-object v5, p4, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 63
    iget-object p4, p4, Lcom/inmobi/media/gc0;->c:Lcom/inmobi/media/lc0;

    .line 64
    invoke-direct {v4, v5, p4}, Lcom/inmobi/media/rb0;-><init>(Ljava/lang/String;Lcom/inmobi/media/lc0;)V

    .line 65
    iput-object p2, v0, Lcom/inmobi/media/hd0;->a:Landroid/content/Context;

    iput-object p3, v0, Lcom/inmobi/media/hd0;->b:Lcom/inmobi/media/sb0;

    iput-object p1, v0, Lcom/inmobi/media/hd0;->c:Ljava/util/Iterator;

    iput v3, v0, Lcom/inmobi/media/hd0;->f:I

    check-cast v2, Lcom/inmobi/media/y4;

    invoke-virtual {v2, p2, v4, v0}, Lcom/inmobi/media/y4;->a(Landroid/content/Context;Lcom/inmobi/media/rb0;Lcom/inmobi/media/hd0;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_3

    return-object v1

    .line 70
    :cond_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
