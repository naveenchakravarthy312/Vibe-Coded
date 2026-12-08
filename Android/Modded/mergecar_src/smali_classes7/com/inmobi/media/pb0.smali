.class public final Lcom/inmobi/media/pb0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/wc0;

.field public final b:Lcom/inmobi/media/hm0;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Ljava/util/List;Lcom/inmobi/media/sb0;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/pb0;->b:Lcom/inmobi/media/hm0;

    .line 199
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 208
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 209
    check-cast v0, Lcom/inmobi/media/gc0;

    .line 210
    iget-object v2, v0, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 211
    iget-object v3, p4, Lcom/inmobi/media/sb0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/qb0;

    .line 212
    instance-of v3, v2, Lcom/inmobi/media/ic0;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/inmobi/media/ic0;

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    if-nez v2, :cond_2

    goto :goto_2

    .line 213
    :cond_2
    iget-object v3, v0, Lcom/inmobi/media/gc0;->b:Lcom/inmobi/media/fc0;

    .line 214
    instance-of v3, v3, Lcom/inmobi/media/ec0;

    if-nez v3, :cond_3

    goto :goto_2

    .line 215
    :cond_3
    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    :goto_2
    if-eqz v1, :cond_0

    .line 410
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 411
    :cond_4
    iput-object p1, p0, Lcom/inmobi/media/pb0;->c:Ljava/util/ArrayList;

    .line 614
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 623
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 624
    check-cast p3, Lcom/inmobi/media/gc0;

    .line 625
    iget-object v0, p3, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 626
    iget-object v2, p4, Lcom/inmobi/media/sb0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/qb0;

    .line 627
    instance-of v2, v0, Lcom/inmobi/media/db0;

    if-eqz v2, :cond_6

    check-cast v0, Lcom/inmobi/media/db0;

    goto :goto_4

    :cond_6
    move-object v0, v1

    :goto_4
    if-nez v0, :cond_7

    goto :goto_5

    .line 628
    :cond_7
    iget-object v2, p3, Lcom/inmobi/media/gc0;->b:Lcom/inmobi/media/fc0;

    .line 629
    instance-of v2, v2, Lcom/inmobi/media/dc0;

    if-nez v2, :cond_8

    :goto_5
    move-object p3, v1

    goto :goto_6

    .line 630
    :cond_8
    invoke-static {p3, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p3

    :goto_6
    if-eqz p3, :cond_5

    .line 831
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 832
    :cond_9
    iput-object p1, p0, Lcom/inmobi/media/pb0;->d:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/util/Set;)Ljava/util/List;
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    sget-object v0, Lcom/inmobi/media/oc0;->c:Lcom/inmobi/media/oc0;

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 89
    :cond_0
    iget-object p2, p0, Lcom/inmobi/media/pb0;->d:Ljava/util/ArrayList;

    .line 272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 281
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :cond_1
    :goto_0
    if-ge v3, v1, :cond_5

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    .line 282
    check-cast v4, Lkotlin/Pair;

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/gc0;

    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/db0;

    .line 283
    iget-object v6, v5, Lcom/inmobi/media/gc0;->b:Lcom/inmobi/media/fc0;

    .line 284
    check-cast v6, Lcom/inmobi/media/dc0;

    .line 285
    invoke-virtual {p0, p1, v5}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Lcom/inmobi/media/gc0;)Z

    move-result v7

    .line 286
    iget-object v8, v5, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "Batched \'"

    if-eqz v7, :cond_2

    .line 287
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\': suppressed by failure policy"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_1

    .line 288
    :cond_2
    iget-object v6, v6, Lcom/inmobi/media/dc0;->b:Ljava/lang/Long;

    .line 289
    invoke-virtual {p0, p1, v8, v6}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 290
    iget-object v4, v5, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 291
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\': interval not yet elapsed"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_1

    .line 292
    :cond_3
    iget-object v6, v4, Lcom/inmobi/media/db0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 293
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    .line 294
    iget-object v7, v5, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    if-lez v6, :cond_4

    .line 295
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\': selected for init interval flush"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 296
    iget-object v6, v5, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 297
    const-string v7, "trigger"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/16 v7, 0x9c8

    .line 298
    invoke-static {v7}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v7

    const-string v8, "errorCode"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x2

    new-array v8, v8, [Lkotlin/Pair;

    aput-object v6, v8, v2

    const/4 v6, 0x1

    aput-object v7, v8, v6

    .line 299
    invoke-static {v8}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v6

    .line 300
    const-string v7, "SynapseCollectorTriggered"

    invoke-static {v7, v6}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 301
    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    goto :goto_1

    .line 302
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\': no pending data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_1
    if-eqz v9, :cond_1

    .line 482
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_5
    return-object v0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 4

    const-string v0, "\'"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 483
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 484
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v2

    invoke-static {p2}, Lcom/inmobi/media/wc0;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 485
    invoke-virtual {v2, v3, p3, p4, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 486
    :catch_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to write lastRunAt for \'"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 488
    :goto_0
    :try_start_1
    iget-object p3, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 489
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-wide/16 v2, 0x0

    .line 490
    invoke-virtual {p1, p3, v2, v3, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 491
    :catch_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to reset failureCount for \'"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_1
    return-void
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Lcom/inmobi/media/fb0;J)V
    .locals 10

    const-string v0, "\'"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 492
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 493
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 494
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 571
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 572
    iget-object v5, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 573
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v5

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    int-to-long v7, v1

    const/4 v9, 0x0

    .line 574
    invoke-virtual {v5, v6, v7, v8, v9}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    if-nez p3, :cond_0

    goto :goto_0

    .line 575
    :cond_0
    iget v5, p3, Lcom/inmobi/media/fb0;->a:I

    if-lez v5, :cond_4

    if-ge v1, v5, :cond_1

    goto :goto_0

    .line 576
    :cond_1
    iget-object p3, p3, Lcom/inmobi/media/fb0;->b:Lcom/inmobi/media/eb0;

    .line 577
    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    if-eqz p3, :cond_3

    if-ne p3, v2, :cond_2

    .line 584
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\' hit max failures \u2014 suppressed"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void

    .line 585
    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 587
    :cond_3
    iget-object p3, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 588
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p3

    invoke-static {p2}, Lcom/inmobi/media/wc0;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 589
    invoke-virtual {p3, v1, p4, p5, v9}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    .line 590
    iget-object p3, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 591
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 592
    invoke-virtual {p1, p3, v3, v4, v9}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V

    .line 593
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\' hit max failures \u2014 rate-limited until next interval"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    :goto_0
    return-void

    .line 601
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to update failureCount for \'"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method public final a(Landroid/content/Context;Lcom/inmobi/media/gc0;)Z
    .locals 4

    .line 1
    iget-object v0, p2, Lcom/inmobi/media/gc0;->d:Lcom/inmobi/media/fb0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2
    :cond_0
    iget-object v2, v0, Lcom/inmobi/media/fb0;->b:Lcom/inmobi/media/eb0;

    .line 3
    sget-object v3, Lcom/inmobi/media/eb0;->b:Lcom/inmobi/media/eb0;

    if-eq v2, v3, :cond_1

    return v1

    .line 5
    :cond_1
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    .line 6
    iget-object p2, p2, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 7
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 9
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    iget-object p1, p1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v2, 0x0

    invoke-interface {p1, p2, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    long-to-int p1, p1

    .line 87
    iget p2, v0, Lcom/inmobi/media/fb0;->a:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lt p1, p2, :cond_2

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_2
    return v1
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 602
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 603
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 619
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 620
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 697
    iget-object p1, p1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-wide/16 v2, -0x1

    invoke-interface {p1, p2, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    cmp-long v2, p1, v2

    if-nez v2, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    .line 698
    :cond_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    .line 699
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 703
    iget-object v2, p0, Lcom/inmobi/media/pb0;->b:Lcom/inmobi/media/hm0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 704
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, p1

    .line 705
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v4, 0x3e8

    mul-long/2addr p1, v4

    cmp-long p1, v2, p1

    if-lez p1, :cond_2

    return v1

    :cond_2
    return v0

    :catch_0
    :cond_3
    return v1
.end method

.method public final b(Landroid/content/Context;Ljava/util/Set;)Ljava/util/ArrayList;
    .locals 12

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pb0;->d:Ljava/util/ArrayList;

    .line 170
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 179
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    if-ge v4, v2, :cond_4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 180
    check-cast v5, Lkotlin/Pair;

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/gc0;

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/db0;

    .line 181
    iget-object v7, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 182
    invoke-interface {p2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_1

    goto/16 :goto_1

    .line 183
    :cond_1
    iget-object v7, v6, Lcom/inmobi/media/gc0;->b:Lcom/inmobi/media/fc0;

    .line 184
    check-cast v7, Lcom/inmobi/media/dc0;

    .line 185
    invoke-virtual {p0, p1, v6}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Lcom/inmobi/media/gc0;)Z

    move-result v9

    const-string v10, "Batched \'"

    if-eqz v9, :cond_2

    .line 186
    iget-object v5, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 187
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\': suppressed by failure policy"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_1

    .line 188
    :cond_2
    iget v7, v7, Lcom/inmobi/media/dc0;->a:I

    .line 189
    iget-object v9, v5, Lcom/inmobi/media/db0;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 190
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v9

    .line 191
    iget-object v11, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    if-lt v9, v7, :cond_3

    .line 192
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\': selected for threshold push"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 193
    iget-object v7, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 194
    const-string v8, "trigger"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v8, 0x9e0

    .line 195
    invoke-static {v8}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v8

    const-string v9, "errorCode"

    invoke-static {v9, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v9, 0x2

    new-array v9, v9, [Lkotlin/Pair;

    aput-object v7, v9, v3

    const/4 v7, 0x1

    aput-object v8, v9, v7

    .line 196
    invoke-static {v9}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v7

    .line 197
    const-string v8, "SynapseCollectorTriggered"

    invoke-static {v8, v7}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 198
    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    goto :goto_1

    .line 199
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\': threshold not met"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_1
    if-eqz v8, :cond_0

    .line 367
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    return-object v1
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 4

    const-string v0, "\'"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 368
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 369
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object v2

    invoke-static {p2}, Lcom/inmobi/media/wc0;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 370
    invoke-virtual {v2, v3, p3, p4, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 371
    :catch_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to write lastRunAt for \'"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 373
    :goto_0
    :try_start_1
    iget-object p3, p0, Lcom/inmobi/media/pb0;->a:Lcom/inmobi/media/wc0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 374
    invoke-static {p1}, Lcom/inmobi/media/wc0;->b(Landroid/content/Context;)Lcom/inmobi/media/lp;

    move-result-object p1

    invoke-static {p2}, Lcom/inmobi/media/wc0;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-wide/16 v2, 0x0

    .line 375
    invoke-virtual {p1, p3, v2, v3, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;JZ)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 376
    :catch_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to reset failureCount for \'"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_1
    return-void
.end method

.method public final c(Landroid/content/Context;Ljava/util/Set;)Ljava/util/ArrayList;
    .locals 12

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pb0;->c:Ljava/util/ArrayList;

    .line 198
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    if-ge v4, v2, :cond_6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 208
    check-cast v5, Lkotlin/Pair;

    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/gc0;

    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/ic0;

    .line 209
    iget-object v7, v6, Lcom/inmobi/media/gc0;->b:Lcom/inmobi/media/fc0;

    .line 210
    check-cast v7, Lcom/inmobi/media/ec0;

    .line 211
    iget-object v8, v7, Lcom/inmobi/media/ec0;->a:Ljava/util/Set;

    .line 212
    instance-of v9, v8, Ljava/util/Collection;

    const/4 v10, 0x0

    const-string v11, "On-demand \'"

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    goto/16 :goto_1

    .line 213
    :cond_1
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/inmobi/media/oc0;

    .line 214
    invoke-interface {p2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 215
    invoke-virtual {p0, p1, v6}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Lcom/inmobi/media/gc0;)Z

    move-result v8

    .line 216
    iget-object v9, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    if-eqz v8, :cond_3

    .line 217
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\': suppressed by failure policy"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_2

    .line 218
    :cond_3
    iget-wide v7, v7, Lcom/inmobi/media/ec0;->b:J

    .line 219
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {p0, p1, v9, v7}, Lcom/inmobi/media/pb0;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;)Z

    move-result v7

    .line 220
    iget-object v8, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    if-nez v7, :cond_4

    .line 221
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\': interval not yet elapsed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_2

    .line 224
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\': selected"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 225
    iget-object v7, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 226
    const-string v8, "trigger"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v8, 0x9c8

    .line 227
    invoke-static {v8}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v8

    const-string v9, "errorCode"

    invoke-static {v9, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v9, 0x2

    new-array v9, v9, [Lkotlin/Pair;

    aput-object v7, v9, v3

    const/4 v7, 0x1

    aput-object v8, v9, v7

    .line 228
    invoke-static {v9}, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;

    move-result-object v7

    .line 229
    const-string v8, "SynapseCollectorTriggered"

    invoke-static {v8, v7}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 230
    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    goto :goto_2

    .line 231
    :cond_5
    :goto_1
    iget-object v5, v6, Lcom/inmobi/media/gc0;->a:Ljava/lang/String;

    .line 232
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\': no matching trigger in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :goto_2
    if-eqz v10, :cond_0

    .line 434
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_6
    return-object v1
.end method
