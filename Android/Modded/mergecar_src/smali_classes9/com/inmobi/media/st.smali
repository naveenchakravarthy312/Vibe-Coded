.class public final Lcom/inmobi/media/st;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/e0;

.field public final b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

.field public final c:Lcom/inmobi/media/ot;

.field public final d:Lcom/inmobi/media/wt;

.field public e:Lcom/inmobi/media/vg0;

.field public final f:Lkotlin/Lazy;

.field public final g:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;Lcom/inmobi/media/ot;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/st;->c:Lcom/inmobi/media/ot;

    .line 8
    new-instance p2, Lcom/inmobi/media/wt;

    invoke-direct {p2, p1}, Lcom/inmobi/media/wt;-><init>(Lcom/inmobi/media/e0;)V

    iput-object p2, p0, Lcom/inmobi/media/st;->d:Lcom/inmobi/media/wt;

    .line 21
    new-instance p1, Lcom/inmobi/media/st$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/st$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/st;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/st;->f:Lkotlin/Lazy;

    .line 29
    new-instance p1, Lcom/inmobi/media/st$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/inmobi/media/st$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/st;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/st;)Lcom/inmobi/media/xs;
    .locals 3

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/st;->d:Lcom/inmobi/media/wt;

    .line 2
    new-instance v0, Lcom/inmobi/media/xs;

    .line 3
    iget-object p0, p0, Lcom/inmobi/media/wt;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object p0, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object v1, p0, Lcom/inmobi/media/u3;->b:Landroid/content/Context;

    .line 6
    iget-object v2, p0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    iget-object p0, p0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 8
    invoke-direct {v0, v1, v2, p0}, Lcom/inmobi/media/xs;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/bm;)V

    return-object v0
.end method

.method public static final b(Lcom/inmobi/media/st;)Lcom/inmobi/media/rt;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/st;->d:Lcom/inmobi/media/wt;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/wt;->b:Lkotlin/Lazy;

    .line 3
    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/rt;

    return-object p0
.end method
