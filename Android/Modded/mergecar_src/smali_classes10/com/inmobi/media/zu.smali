.class public final synthetic Lcom/inmobi/media/zu;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/bv;)V
    .locals 7

    .line 1
    const-class v3, Lcom/inmobi/media/bv;

    const-string v5, "transitionToFetchedState(Lcom/inmobi/media/ads/context/AdComponent;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;)V"

    const/4 v6, 0x0

    const/4 v1, 0x2

    const-string v4, "transitionToFetchedState"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    move-object v1, p1

    check-cast v1, Lcom/inmobi/media/e0;

    move-object v2, p2

    check-cast v2, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    iget-object p1, p0, Lkotlin/jvm/internal/FunctionReferenceImpl;->receiver:Ljava/lang/Object;

    check-cast p1, Lcom/inmobi/media/bv;

    .line 47
    iget-object p2, p1, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_0

    .line 48
    const-string v0, "AUM-NativeLoadResponseState"

    const-string v3, "transitionToFetchedState - validation successful, transitioning to fetched state"

    invoke-virtual {p2, v0, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    :cond_0
    new-instance v0, Lcom/inmobi/media/mu;

    .line 52
    iget-object v3, p1, Lcom/inmobi/media/bv;->p:Lcom/inmobi/media/y3;

    .line 53
    iget-object v4, p1, Lcom/inmobi/media/bv;->q:Lcom/inmobi/media/vt;

    .line 54
    iget-object v5, p1, Lcom/inmobi/media/bv;->r:Lcom/inmobi/media/ot;

    .line 55
    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/mu;-><init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    .line 62
    iget-object p2, p1, Lcom/inmobi/media/bv;->r:Lcom/inmobi/media/ot;

    invoke-virtual {p2, v0, p1}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    .line 63
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
