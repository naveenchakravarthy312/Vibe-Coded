.class public final Lcom/inmobi/media/z40;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/CancellableContinuationImpl;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b50;Lkotlinx/coroutines/CancellableContinuationImpl;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/z40;->a:Lkotlinx/coroutines/CancellableContinuationImpl;

    iput-object p3, p0, Lcom/inmobi/media/z40;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/p40;)V
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "trackPurchase: snapshot="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/z40;->a:Lkotlinx/coroutines/CancellableContinuationImpl;

    .line 5
    invoke-static {v0, p1, v0}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    return-void

    .line 6
    :cond_0
    iget v1, p1, Lcom/inmobi/media/p40;->a:I

    if-nez v1, :cond_1

    .line 7
    iget v2, p1, Lcom/inmobi/media/p40;->b:I

    if-nez v2, :cond_1

    .line 8
    new-instance p1, Lcom/inmobi/media/t40;

    iget-object v1, p0, Lcom/inmobi/media/z40;->b:Ljava/lang/String;

    const/16 v2, 0x8ba

    invoke-direct {p1, v2, v1}, Lcom/inmobi/media/t40;-><init>(SLjava/lang/String;)V

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/z40;->a:Lkotlinx/coroutines/CancellableContinuationImpl;

    .line 10
    invoke-static {p1, v1, v0}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    return-void

    .line 11
    :cond_1
    iget v2, p1, Lcom/inmobi/media/p40;->b:I

    .line 12
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No of In-App Purchases: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n                                            | and No of Subscriptions: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n                                        "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 13
    invoke-static {v1, v0, v2, v0}, Lkotlin/text/StringsKt;->trimMargin$default(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    .line 15
    new-instance v0, Lcom/inmobi/media/u40;

    iget-object v1, p0, Lcom/inmobi/media/z40;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/inmobi/media/u40;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/inmobi/media/z40;->a:Lkotlinx/coroutines/CancellableContinuationImpl;

    .line 16
    invoke-static {v0, v1, p1}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    return-void
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/inmobi/media/p40;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/z40;->a(Lcom/inmobi/media/p40;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
