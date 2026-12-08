.class public final Lcom/inmobi/media/mt;
.super Lcom/inmobi/media/y6;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lcom/inmobi/media/au;

.field public final c:Lkotlin/jvm/functions/Function0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/au;Lkotlin/jvm/functions/Function0;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/mt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/inmobi/media/mt$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/au;)V

    invoke-direct {p0, v0}, Lcom/inmobi/media/y6;-><init>(Lkotlin/jvm/functions/Function0;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/mt;->b:Lcom/inmobi/media/au;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/mt;->c:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/au;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/au;->a:Lcom/inmobi/media/i1;

    .line 2
    invoke-static {p0}, Lcom/inmobi/media/cu;->a(Lcom/inmobi/media/i1;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final b(Lcom/inmobi/media/v7;)V
    .locals 4

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/qn0;

    if-eqz v0, :cond_0

    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/qn0;

    .line 2
    iget-object v1, v1, Lcom/inmobi/media/qn0;->b:Ljava/util/List;

    goto :goto_0

    .line 3
    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 4
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/mt;->c:Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 6
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_3

    :cond_1
    if-eqz v0, :cond_2

    .line 8
    check-cast p1, Lcom/inmobi/media/qn0;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/qn0;->a:Ljava/util/Map;

    goto :goto_1

    .line 10
    :cond_2
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p1

    .line 18
    :goto_1
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 19
    iget-object v2, p0, Lcom/inmobi/media/mt;->b:Lcom/inmobi/media/au;

    invoke-static {v1, v2, p1}, Lcom/inmobi/media/cu;->a(Ljava/lang/String;Lcom/inmobi/media/au;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 20
    sget-object v2, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 21
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 190
    invoke-static {v1, v2, v3}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V

    goto :goto_2

    :cond_3
    :goto_3
    return-void
.end method
