.class public final Lcom/inmobi/media/tt;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/cn0;
.implements Lcom/inmobi/media/f;


# instance fields
.field public final a:Lcom/inmobi/media/st;

.field public final b:Lcom/inmobi/media/xt;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/st;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 4
    new-instance v0, Lcom/inmobi/media/xt;

    invoke-direct {v0, p1}, Lcom/inmobi/media/xt;-><init>(Lcom/inmobi/media/st;)V

    iput-object v0, p0, Lcom/inmobi/media/tt;->b:Lcom/inmobi/media/xt;

    return-void
.end method


# virtual methods
.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/inmobi/media/tt;->b:Lcom/inmobi/media/xt;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/xt;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a(D)Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 13
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 14
    invoke-static {v0, p1, p2}, Lcom/inmobi/media/bn0;->a(Lcom/inmobi/media/e0;D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(ID)Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/inmobi/media/tt;->a:Lcom/inmobi/media/st;

    .line 16
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 17
    invoke-static {v0, p1, p2, p3}, Lcom/inmobi/media/bn0;->a(Lcom/inmobi/media/e0;ID)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/tt;->b:Lcom/inmobi/media/xt;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/xt;->c:Lcom/inmobi/media/o90;

    .line 3
    instance-of v1, v0, Lcom/inmobi/media/ix;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/ix;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 5
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 6
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 7
    const-string v2, "NativeRenderedState"

    const-string v3, "takeAction"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    iget-object v0, v0, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/jx;->p:Lkotlin/Lazy;

    .line 10
    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/xu;

    .line 11
    invoke-virtual {v0}, Lcom/inmobi/media/xu;->b()V

    :cond_2
    return-void
.end method
