.class public final Lcom/inmobi/media/a50;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/b50;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lkotlinx/coroutines/CancellableContinuationImpl;

.field public final synthetic d:Lcom/android/billingclient/api/BillingClient;

.field public final synthetic e:Lcom/inmobi/media/l40;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b50;Ljava/lang/String;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/android/billingclient/api/BillingClient;Lcom/inmobi/media/l40;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/a50;->a:Lcom/inmobi/media/b50;

    iput-object p2, p0, Lcom/inmobi/media/a50;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/inmobi/media/a50;->c:Lkotlinx/coroutines/CancellableContinuationImpl;

    iput-object p4, p0, Lcom/inmobi/media/a50;->d:Lcom/android/billingclient/api/BillingClient;

    iput-object p5, p0, Lcom/inmobi/media/a50;->e:Lcom/inmobi/media/l40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/o30;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "acquireConnection: result="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 3
    instance-of v0, p1, Lcom/inmobi/media/m30;

    if-eqz v0, :cond_0

    .line 4
    check-cast p1, Lcom/inmobi/media/m30;

    .line 5
    iget v0, p1, Lcom/inmobi/media/m30;->a:I

    .line 6
    iget-object v1, p1, Lcom/inmobi/media/m30;->b:Ljava/lang/String;

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connection failed: statusCode="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", message="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 8
    new-instance v0, Lcom/inmobi/media/s40;

    .line 9
    iget p1, p1, Lcom/inmobi/media/m30;->a:I

    .line 10
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/inmobi/media/a50;->b:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lcom/inmobi/media/s40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/inmobi/media/a50;->c:Lkotlinx/coroutines/CancellableContinuationImpl;

    const/4 v1, 0x0

    .line 11
    invoke-static {v0, p1, v1}, Lcom/inmobi/media/b50;->a(Lcom/inmobi/media/x40;Lkotlinx/coroutines/CancellableContinuationImpl;Lcom/inmobi/media/p40;)V

    return-void

    .line 12
    :cond_0
    instance-of p1, p1, Lcom/inmobi/media/n30;

    if-eqz p1, :cond_1

    .line 13
    iget-object p1, p0, Lcom/inmobi/media/a50;->a:Lcom/inmobi/media/b50;

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/a50;->d:Lcom/android/billingclient/api/BillingClient;

    iget-object v1, p0, Lcom/inmobi/media/a50;->e:Lcom/inmobi/media/l40;

    iget-object v2, p0, Lcom/inmobi/media/a50;->b:Ljava/lang/String;

    new-instance v3, Lcom/inmobi/media/z40;

    iget-object v4, p0, Lcom/inmobi/media/a50;->c:Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-direct {v3, p1, v4, v2}, Lcom/inmobi/media/z40;-><init>(Lcom/inmobi/media/b50;Lkotlinx/coroutines/CancellableContinuationImpl;Ljava/lang/String;)V

    .line 15
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/inmobi/media/b50;->a(Lcom/android/billingclient/api/BillingClient;Lcom/inmobi/media/l40;Ljava/lang/String;Lcom/inmobi/media/z40;)V

    return-void

    .line 16
    :cond_1
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/inmobi/media/o30;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/a50;->a(Lcom/inmobi/media/o30;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
