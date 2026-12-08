.class public final Lcom/inmobi/media/o40;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final c:Ljava/util/Set;


# instance fields
.field public final a:Lcom/inmobi/media/l40;

.field public final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x8

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "product.productType"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "product.name"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "product.title"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "product.oneTime.formattedPrice"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "product.oneTime.priceCurrencyCode"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "product.subscription.formattedPrice"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "product.subscription.billingPeriod"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "product.subscription.billingCycleCount"

    aput-object v2, v0, v1

    .line 2
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/o40;->c:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/inmobi/media/l40;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/o40;->b:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lkotlin/jvm/functions/Function1;Ljava/util/List;IILcom/inmobi/media/o40;Ljava/util/Map;)Lkotlin/Unit;
    .locals 9

    if-nez p5, :cond_0

    const/4 p1, 0x0

    .line 629
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 743
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 744
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 745
    check-cast v1, Lcom/inmobi/media/s80;

    .line 746
    new-instance v2, Lcom/inmobi/media/e40;

    .line 747
    iget-object v3, v1, Lcom/inmobi/media/s80;->a:Lcom/inmobi/media/e40;

    .line 748
    iget-object v3, v3, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    .line 749
    iget-object v4, p4, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 750
    iget-object v5, v1, Lcom/inmobi/media/s80;->b:Ljava/lang/String;

    .line 751
    iget-object v1, v1, Lcom/inmobi/media/s80;->c:Ljava/lang/String;

    .line 752
    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {p5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails;

    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto/16 :goto_1

    .line 753
    :cond_1
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 754
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getProductType()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.productType"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 755
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.name"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 756
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getTitle()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.title"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 757
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getOneTimePurchaseOfferDetails()Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 758
    invoke-virtual {v6}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getFormattedPrice()Ljava/lang/String;

    move-result-object v7

    const-string v8, "product.oneTime.formattedPrice"

    invoke-static {v4, v8, v7, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 759
    invoke-virtual {v6}, Lcom/android/billingclient/api/ProductDetails$OneTimePurchaseOfferDetails;->getPriceCurrencyCode()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.oneTime.priceCurrencyCode"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 761
    :cond_2
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails;->getSubscriptionOfferDetails()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;

    if-eqz v1, :cond_3

    .line 762
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$SubscriptionOfferDetails;->getPricingPhases()Lcom/android/billingclient/api/ProductDetails$PricingPhases;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 763
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$PricingPhases;->getPricingPhaseList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 764
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/ProductDetails$PricingPhase;

    if-eqz v1, :cond_3

    .line 766
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getFormattedPrice()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.subscription.formattedPrice"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 767
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getBillingPeriod()Ljava/lang/String;

    move-result-object v6

    const-string v7, "product.subscription.billingPeriod"

    invoke-static {v4, v7, v6, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 770
    invoke-virtual {v1}, Lcom/android/billingclient/api/ProductDetails$PricingPhase;->getBillingCycleCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 771
    const-string v6, "product.subscription.billingCycleCount"

    invoke-static {v4, v6, v1, v5}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    :cond_3
    move-object v1, v5

    .line 772
    :goto_1
    invoke-static {v3, v1}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 773
    invoke-direct {v2, v1}, Lcom/inmobi/media/e40;-><init>(Ljava/util/Map;)V

    .line 885
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 886
    :cond_4
    new-instance p1, Lcom/inmobi/media/p40;

    invoke-direct {p1, p2, p3, v0}, Lcom/inmobi/media/p40;-><init>(IILjava/util/List;)V

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V
    .locals 0

    if-nez p2, :cond_0

    goto :goto_0

    .line 888
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/l40;->a()Ljava/util/Set;

    move-result-object p0

    .line 889
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    :goto_0
    return-void

    .line 892
    :cond_1
    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(IILjava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 18

    move-object/from16 v5, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v1, p4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p5 .. p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, v5, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 2
    iget-boolean v2, v0, Lcom/inmobi/media/l40;->a:Z

    const/4 v6, 0x0

    if-eqz v2, :cond_0

    .line 3
    iget v0, v0, Lcom/inmobi/media/l40;->b:I

    invoke-static {v0, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v6

    :goto_0
    if-nez v0, :cond_2

    .line 4
    invoke-interface/range {p3 .. p3}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 7
    iget-object v0, v5, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 8
    iget-boolean v2, v0, Lcom/inmobi/media/l40;->a:Z

    if-eqz v2, :cond_1

    .line 9
    iget v0, v0, Lcom/inmobi/media/l40;->b:I

    if-nez v0, :cond_1

    .line 10
    new-instance v0, Lcom/inmobi/media/v40;

    .line 12
    iget-object v2, v5, Lcom/inmobi/media/o40;->b:Ljava/lang/String;

    const/16 v6, 0x982

    .line 13
    invoke-direct {v0, v6, v2}, Lcom/inmobi/media/v40;-><init>(SLjava/lang/String;)V

    .line 16
    invoke-static {v0}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V

    .line 18
    :cond_1
    new-instance v0, Lcom/inmobi/media/p40;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v3, v4, v2}, Lcom/inmobi/media/p40;-><init>(IILjava/util/List;)V

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 134
    :cond_2
    new-instance v0, Lcom/inmobi/media/n40;

    invoke-direct {v0}, Lcom/inmobi/media/n40;-><init>()V

    move-object/from16 v2, p3

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 135
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 136
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/16 v9, 0xa

    if-eqz v8, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 137
    check-cast v8, Lcom/inmobi/media/t80;

    .line 138
    iget-object v10, v5, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 139
    iget-object v11, v8, Lcom/inmobi/media/t80;->a:Lcom/android/billingclient/api/Purchase;

    .line 140
    invoke-virtual {v11}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 234
    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v11, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v12, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 235
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 236
    check-cast v11, Ljava/lang/String;

    .line 237
    new-instance v13, Lcom/inmobi/media/s80;

    .line 238
    new-instance v14, Lcom/inmobi/media/e40;

    .line 239
    new-instance v15, Ljava/util/LinkedHashMap;

    invoke-direct {v15}, Ljava/util/LinkedHashMap;-><init>()V

    .line 240
    iget-object v6, v8, Lcom/inmobi/media/t80;->a:Lcom/android/billingclient/api/Purchase;

    .line 241
    invoke-virtual {v6}, Lcom/android/billingclient/api/Purchase;->getPurchaseTime()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    move-object/from16 v16, v0

    const-string v0, "purchase.purchaseTime"

    invoke-static {v10, v0, v6, v15}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 242
    iget-object v0, v8, Lcom/inmobi/media/t80;->a:Lcom/android/billingclient/api/Purchase;

    .line 243
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getQuantity()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v6, "purchase.quantity"

    invoke-static {v10, v6, v0, v15}, Lcom/inmobi/media/o40;->a(Lcom/inmobi/media/l40;Ljava/lang/String;Ljava/lang/Object;Ljava/util/LinkedHashMap;)V

    .line 244
    invoke-direct {v14, v15}, Lcom/inmobi/media/e40;-><init>(Ljava/util/Map;)V

    .line 245
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 246
    iget-object v0, v8, Lcom/inmobi/media/t80;->b:Ljava/lang/String;

    .line 247
    invoke-direct {v13, v14, v11, v0}, Lcom/inmobi/media/s80;-><init>(Lcom/inmobi/media/e40;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v16

    const/4 v6, 0x0

    goto :goto_2

    :cond_3
    move-object/from16 v16, v0

    .line 343
    invoke-static {v7, v12}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    const/4 v6, 0x0

    goto :goto_1

    .line 344
    :cond_4
    iget-object v0, v5, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 345
    iget-boolean v6, v0, Lcom/inmobi/media/l40;->a:Z

    if-eqz v6, :cond_5

    .line 346
    iget v0, v0, Lcom/inmobi/media/l40;->b:I

    const/4 v6, 0x0

    invoke-static {v0, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    move v0, v6

    .line 347
    :goto_3
    invoke-static {v0, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-static {v7, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    .line 349
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 463
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    .line 464
    :cond_6
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/s80;

    .line 465
    iget-object v6, v6, Lcom/inmobi/media/s80;->a:Lcom/inmobi/media/e40;

    .line 466
    iget-object v6, v6, Lcom/inmobi/media/e40;->a:Ljava/util/Map;

    .line 467
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_5

    .line 468
    :cond_8
    :goto_4
    new-instance v2, Lcom/inmobi/media/v40;

    .line 470
    iget-object v6, v5, Lcom/inmobi/media/o40;->b:Ljava/lang/String;

    const/16 v7, 0x983

    .line 471
    invoke-direct {v2, v7, v6}, Lcom/inmobi/media/v40;-><init>(SLjava/lang/String;)V

    .line 474
    invoke-static {v2}, Lcom/inmobi/media/y40;->a(Lcom/inmobi/media/x40;)V

    .line 477
    :cond_9
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, v5, Lcom/inmobi/media/o40;->a:Lcom/inmobi/media/l40;

    .line 478
    iget-boolean v6, v2, Lcom/inmobi/media/l40;->a:Z

    if-nez v6, :cond_a

    goto :goto_7

    .line 479
    :cond_a
    invoke-virtual {v2}, Lcom/inmobi/media/l40;->a()Ljava/util/Set;

    move-result-object v2

    .line 515
    instance-of v6, v2, Ljava/util/Collection;

    if-eqz v6, :cond_b

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_7

    .line 516
    :cond_b
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 517
    sget-object v7, Lcom/inmobi/media/o40;->c:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    move-object v2, v0

    .line 518
    new-instance v0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;IILcom/inmobi/media/o40;)V

    move-object/from16 v1, p5

    invoke-interface {v1, v2, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_c
    move-object v5, v2

    move-object v2, v0

    move-object v0, v5

    move-object v5, v1

    move-object/from16 v1, p5

    move-object v1, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v5

    move-object/from16 v5, p0

    goto :goto_6

    :cond_d
    :goto_7
    move-object v2, v0

    move-object v5, v1

    .line 623
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v2, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 624
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 625
    check-cast v2, Lcom/inmobi/media/s80;

    .line 626
    iget-object v2, v2, Lcom/inmobi/media/s80;->a:Lcom/inmobi/media/e40;

    .line 627
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 628
    :cond_e
    new-instance v1, Lcom/inmobi/media/p40;

    invoke-direct {v1, v3, v4, v0}, Lcom/inmobi/media/p40;-><init>(IILjava/util/List;)V

    invoke-interface {v5, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
