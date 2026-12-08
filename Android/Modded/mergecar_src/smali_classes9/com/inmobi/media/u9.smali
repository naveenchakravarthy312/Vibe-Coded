.class public final Lcom/inmobi/media/u9;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/b70;

.field public final b:Z

.field public final c:Z

.field public final d:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;ZZLcom/inmobi/media/am;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    .line 3
    iput-boolean p2, p0, Lcom/inmobi/media/u9;->b:Z

    .line 4
    iput-boolean p3, p0, Lcom/inmobi/media/u9;->c:Z

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/u9;Landroid/view/View;)V
    .locals 1

    .line 107
    :try_start_0
    iget-object p0, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->p()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 111
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Encountered unexpected error in processing close request: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    const-string p0, "InMobi"

    const-string p1, "SDK encountered unexpected error in processing close request"

    const/4 v0, 0x2

    invoke-static {v0, p0, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/u9;Landroid/view/ViewGroup;Lcom/inmobi/media/gn0;)V
    .locals 11

    .line 6
    invoke-virtual {p0}, Lcom/inmobi/media/u9;->a()Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 7
    iget-boolean v2, p0, Lcom/inmobi/media/u9;->b:Z

    const v3, 0x7effffff

    const-string v4, "default"

    const v5, 0xfffc

    const-string v6, "CloseButtonHandler"

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v2, :cond_5

    if-eqz p1, :cond_0

    .line 8
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v8

    :goto_0
    if-eqz v2, :cond_2

    .line 10
    iget-object v5, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    if-eqz v5, :cond_1

    check-cast v5, Lcom/inmobi/media/bm;

    const-string v9, "Close button already present, not adding again"

    invoke-virtual {v5, v6, v9}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_1
    invoke-virtual {p0, v2}, Lcom/inmobi/media/u9;->a(Landroid/view/View;)V

    goto/16 :goto_3

    .line 14
    :cond_2
    new-instance v2, Lcom/inmobi/media/fd;

    .line 15
    iget-object v9, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    iget-object v10, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    .line 18
    invoke-direct {v2, v9, v7, v10}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    .line 23
    invoke-virtual {v2, v5}, Landroid/view/View;->setId(I)V

    .line 24
    sget-object v5, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->x()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 25
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setElevation(F)V

    .line 27
    :cond_3
    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    invoke-virtual {p0, v2}, Lcom/inmobi/media/u9;->a(Landroid/view/View;)V

    if-eqz p1, :cond_4

    .line 29
    invoke-virtual {p1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    :cond_4
    iget v2, p2, Lcom/inmobi/media/gn0;->b:I

    .line 31
    iget v5, p2, Lcom/inmobi/media/gn0;->c:I

    .line 32
    invoke-virtual {v0, v7, v2, v5, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_3

    .line 33
    :cond_5
    iget-object v2, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 35
    iget-object v5, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    iget-object v5, v5, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/inmobi/media/b70;

    if-eqz v5, :cond_6

    .line 37
    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5, v2}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;)V

    .line 40
    :cond_6
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v9, v5, Landroid/view/ViewGroup;

    if-eqz v9, :cond_7

    check-cast v5, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_7
    move-object v5, v8

    :goto_1
    if-eqz v5, :cond_8

    invoke-virtual {v5, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    :cond_8
    move-object v2, v8

    :goto_2
    if-nez v2, :cond_a

    .line 41
    :cond_9
    iget-object v2, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    if-eqz v2, :cond_a

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v5, "Close button not present, not removing"

    invoke-virtual {v2, v6, v5}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 42
    :cond_a
    :goto_3
    iget-boolean v2, p0, Lcom/inmobi/media/u9;->c:Z

    const v5, 0xfffb

    if-eqz v2, :cond_10

    if-eqz p1, :cond_b

    .line 43
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    :cond_b
    if-eqz v8, :cond_d

    .line 45
    iget-object p1, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    if-eqz p1, :cond_c

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Close region already present, not adding again"

    invoke-virtual {p1, v6, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_c
    invoke-virtual {p0, v8}, Lcom/inmobi/media/u9;->a(Landroid/view/View;)V

    return-void

    .line 49
    :cond_d
    new-instance v2, Lcom/inmobi/media/fd;

    .line 50
    iget-object v4, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    iget-object v6, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    const/4 v8, 0x1

    .line 53
    invoke-direct {v2, v4, v8, v6}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    .line 58
    invoke-virtual {v2, v5}, Landroid/view/View;->setId(I)V

    .line 59
    sget-object v4, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/ud;->x()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 60
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setElevation(F)V

    .line 62
    :cond_e
    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-virtual {p0, v2}, Lcom/inmobi/media/u9;->a(Landroid/view/View;)V

    if-eqz p1, :cond_f

    .line 64
    invoke-virtual {p1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    :cond_f
    iget p0, p2, Lcom/inmobi/media/gn0;->b:I

    .line 66
    iget p1, p2, Lcom/inmobi/media/gn0;->c:I

    .line 67
    invoke-virtual {v0, v7, p0, p1, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    return-void

    .line 68
    :cond_10
    iget-object p1, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_14

    .line 70
    iget-object p2, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    iget-object p2, p2, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/b70;

    if-eqz p2, :cond_11

    .line 72
    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object p2

    if-eqz p2, :cond_11

    invoke-virtual {p2, p1}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;)V

    .line 75
    :cond_11
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_12

    check-cast p2, Landroid/view/ViewGroup;

    goto :goto_4

    :cond_12
    move-object p2, v8

    :goto_4
    if-eqz p2, :cond_13

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_13
    if-nez v8, :cond_15

    .line 76
    :cond_14
    iget-object p0, p0, Lcom/inmobi/media/u9;->d:Lcom/inmobi/media/am;

    if-eqz p0, :cond_15

    check-cast p0, Lcom/inmobi/media/bm;

    const-string p1, "Close region not present, not removing"

    invoke-virtual {p0, v6, p1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_15
    return-void
.end method


# virtual methods
.method public final a()Lkotlin/Pair;
    .locals 4

    .line 83
    invoke-static {}, Lcom/inmobi/media/ie;->d()Lcom/inmobi/media/ke;

    move-result-object v0

    .line 84
    iget v0, v0, Lcom/inmobi/media/ke;->c:F

    .line 85
    new-instance v1, Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/u9;)V

    .line 101
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v3, 0x42480000    # 50.0f

    mul-float/2addr v0, v3

    float-to-int v0, v0

    invoke-direct {v2, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xb

    .line 105
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 106
    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method public final a(Landroid/view/View;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    iget-object v0, v0, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 81
    sget-object v1, Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;->CLOSE_AD:Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;

    .line 82
    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/gn0;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/u9;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0xfffe

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {v0}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Lcom/inmobi/media/u9$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lcom/inmobi/media/u9$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/u9;Landroid/view/ViewGroup;Lcom/inmobi/media/gn0;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method
