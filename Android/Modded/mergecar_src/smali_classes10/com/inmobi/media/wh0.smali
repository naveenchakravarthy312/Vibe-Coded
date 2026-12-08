.class public final Lcom/inmobi/media/wh0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final b:Lcom/inmobi/media/au;

.field public final c:Lcom/inmobi/media/vh0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ug0;Lcom/inmobi/media/i1;Lcom/inmobi/media/rk0;)V
    .locals 12

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/inmobi/media/wh0;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 12
    new-instance v0, Lcom/inmobi/media/au;

    .line 13
    iget-object v2, p1, Lcom/inmobi/media/ug0;->a:Ljava/lang/String;

    .line 14
    iget-object v3, p1, Lcom/inmobi/media/ug0;->b:Ljava/lang/String;

    const/16 v4, 0x18

    .line 15
    invoke-direct {v0, p2, v2, v3, v4}, Lcom/inmobi/media/au;-><init>(Lcom/inmobi/media/i1;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/inmobi/media/wh0;->b:Lcom/inmobi/media/au;

    .line 16
    iget-object p2, p1, Lcom/inmobi/media/ug0;->d:Ljava/util/ArrayList;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 18
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v1

    :cond_0
    :goto_0
    if-ge v3, v2, :cond_1

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v5, v4

    check-cast v5, Lcom/inmobi/media/kx;

    .line 19
    instance-of v6, v5, Lcom/inmobi/media/ne;

    if-nez v6, :cond_0

    .line 20
    iget-object v5, v5, Lcom/inmobi/media/kx;->b:Ljava/lang/String;

    .line 21
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    const-string v6, "Impression"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 61
    const-string v6, "click"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 62
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 63
    :cond_1
    iget-object p2, p1, Lcom/inmobi/media/ug0;->d:Ljava/util/ArrayList;

    .line 64
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v1

    :cond_2
    :goto_1
    if-ge v4, v3, :cond_3

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    instance-of v6, v5, Lcom/inmobi/media/ne;

    if-eqz v6, :cond_2

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 75
    :cond_3
    new-instance p2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {p2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 76
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v1

    :goto_2
    if-ge v4, v3, :cond_5

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 77
    check-cast v5, Lcom/inmobi/media/ne;

    .line 78
    new-instance v6, Lcom/inmobi/media/le;

    .line 79
    iget v7, p1, Lcom/inmobi/media/ug0;->c:I

    .line 80
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    iget-object v8, v5, Lcom/inmobi/media/ne;->c:Ljava/lang/String;

    const/4 v9, 0x2

    const/4 v10, 0x0

    .line 82
    const-string v11, "%"

    invoke-static {v8, v11, v1, v9, v10}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    .line 83
    iget-object v9, v5, Lcom/inmobi/media/ne;->c:Ljava/lang/String;

    if-eqz v8, :cond_4

    const/4 v8, 0x1

    .line 84
    :try_start_0
    invoke-static {v9, v8}, Lkotlin/text/StringsKt;->dropLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move v8, v1

    :goto_3
    mul-int/2addr v7, v8

    .line 85
    div-int/lit8 v7, v7, 0x64

    goto :goto_4

    .line 87
    :cond_4
    invoke-static {v9}, Lcom/inmobi/media/th0;->a(Ljava/lang/String;)I

    move-result v7

    .line 88
    :goto_4
    iget-object v5, v5, Lcom/inmobi/media/kx;->a:Ljava/lang/String;

    .line 89
    invoke-direct {v6, v5, v7}, Lcom/inmobi/media/le;-><init>(Ljava/lang/String;I)V

    .line 219
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 220
    :cond_5
    new-instance p1, Lcom/inmobi/media/xh0;

    invoke-direct {p1, p3, v0, p2}, Lcom/inmobi/media/xh0;-><init>(Lcom/inmobi/media/rk0;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 228
    new-instance p2, Lcom/inmobi/media/vh0;

    iget-object p3, p0, Lcom/inmobi/media/wh0;->b:Lcom/inmobi/media/au;

    invoke-direct {p2, p3, p1}, Lcom/inmobi/media/vh0;-><init>(Lcom/inmobi/media/au;Lcom/inmobi/media/xh0;)V

    iput-object p2, p0, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    return-void
.end method
