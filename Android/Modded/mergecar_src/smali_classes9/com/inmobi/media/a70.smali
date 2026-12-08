.class public final Lcom/inmobi/media/a70;
.super Lcom/inmobi/media/fn0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/b70;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/a70;->a:Lcom/inmobi/media/b70;

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/fn0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/wz;Lcom/inmobi/media/hn0;)V
    .locals 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/a70;->a:Lcom/inmobi/media/b70;

    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/wz;Lcom/inmobi/media/hn0;)V

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/a70;->a:Lcom/inmobi/media/b70;

    .line 5
    iget-object p2, p2, Lcom/inmobi/media/hn0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/gn0;

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 6
    :cond_0
    iget p2, p1, Lcom/inmobi/media/gn0;->b:I

    if-nez p2, :cond_1

    .line 7
    iget p2, p1, Lcom/inmobi/media/gn0;->c:I

    if-nez p2, :cond_1

    goto/16 :goto_4

    .line 8
    :cond_1
    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->setCloseAssetArea(Lcom/inmobi/media/gn0;)V

    .line 9
    sget-object p1, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 10
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object p1

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 12
    const-string p2, "default"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 13
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    iget-object p1, p1, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/b70;

    goto :goto_0

    :cond_2
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_b

    .line 15
    iget-object p2, v0, Lcom/inmobi/media/b70;->h1:Lcom/inmobi/media/gn0;

    .line 16
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0xfffc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/inmobi/media/fd;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    check-cast v0, Lcom/inmobi/media/fd;

    goto :goto_1

    :cond_3
    move-object v0, v2

    :goto_1
    if-nez v0, :cond_4

    goto :goto_4

    .line 93
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    const v1, 0xfffb

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v1, p1, Lcom/inmobi/media/fd;

    if-eqz v1, :cond_5

    check-cast p1, Lcom/inmobi/media/fd;

    goto :goto_2

    :cond_5
    move-object p1, v2

    :goto_2
    if-nez p1, :cond_6

    goto :goto_4

    .line 95
    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_7

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    goto :goto_3

    :cond_7
    move-object v0, v2

    :goto_3
    if-nez v0, :cond_8

    goto :goto_4

    .line 96
    :cond_8
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of v1, p1, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_9

    move-object v2, p1

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    :cond_9
    if-nez v2, :cond_a

    goto :goto_4

    .line 97
    :cond_a
    iget p1, p2, Lcom/inmobi/media/gn0;->b:I

    .line 98
    iget v1, p2, Lcom/inmobi/media/gn0;->c:I

    const/4 v3, 0x0

    .line 99
    invoke-virtual {v0, v3, p1, v1, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 100
    iget p1, p2, Lcom/inmobi/media/gn0;->b:I

    .line 101
    iget p2, p2, Lcom/inmobi/media/gn0;->c:I

    .line 102
    invoke-virtual {v2, v3, p1, p2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :cond_b
    :goto_4
    return-void
.end method

.method public final a()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/a70;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getViewState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Hidden"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
