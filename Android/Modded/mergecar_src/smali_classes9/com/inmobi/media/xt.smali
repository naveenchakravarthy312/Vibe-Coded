.class public final Lcom/inmobi/media/xt;
.super Lcom/inmobi/media/r90;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l50;
.implements Lcom/inmobi/media/mf0;
.implements Lcom/inmobi/media/f;


# instance fields
.field public volatile c:Lcom/inmobi/media/o90;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/st;)V
    .locals 1

    .line 1
    iget-object v0, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 5
    invoke-direct {p0, v0}, Lcom/inmobi/media/r90;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    .line 6
    new-instance v0, Lcom/inmobi/media/iu;

    invoke-direct {v0, p1, p0}, Lcom/inmobi/media/iu;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/xt;)V

    iput-object v0, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/o90;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    return-object v0
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    .line 3
    instance-of v1, v0, Lcom/inmobi/media/f;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/f;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lcom/inmobi/media/f;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_1

    return-object p1

    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 2

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    .line 6
    instance-of v1, v0, Lcom/inmobi/media/l50;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/l50;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lcom/inmobi/media/l50;->a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V

    :cond_1
    return-void
.end method

.method public final a(Lcom/inmobi/media/o90;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iput-object p1, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    return-void
.end method

.method public final f()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    .line 2
    instance-of v1, v0, Lcom/inmobi/media/mf0;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/mf0;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/inmobi/media/mf0;->f()V

    :cond_1
    return-void
.end method
