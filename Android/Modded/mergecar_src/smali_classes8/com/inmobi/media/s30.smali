.class public final Lcom/inmobi/media/s30;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/android/billingclient/api/BillingClientStateListener;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/a50;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/a50;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/s30;->a:Lcom/inmobi/media/a50;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBillingServiceDisconnected()V
    .locals 6

    .line 1
    sget-object v0, Lcom/inmobi/media/d40;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    new-instance v3, Lcom/inmobi/media/q30;

    iget-object v1, p0, Lcom/inmobi/media/s30;->a:Lcom/inmobi/media/a50;

    const/4 v2, 0x0

    invoke-direct {v3, v1, v2}, Lcom/inmobi/media/q30;-><init>(Lcom/inmobi/media/a50;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onBillingSetupFinished(Lcom/android/billingclient/api/BillingResult;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onBillingSetupFinished - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 3
    sget-object p1, Lcom/inmobi/media/n30;->a:Lcom/inmobi/media/n30;

    goto :goto_0

    .line 5
    :cond_0
    new-instance v0, Lcom/inmobi/media/m30;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getDebugMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1, v1}, Lcom/inmobi/media/m30;-><init>(Ljava/lang/String;I)V

    move-object p1, v0

    .line 6
    :goto_0
    sget-object v0, Lcom/inmobi/media/d40;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 7
    new-instance v3, Lcom/inmobi/media/r30;

    iget-object v1, p0, Lcom/inmobi/media/s30;->a:Lcom/inmobi/media/a50;

    const/4 v2, 0x0

    invoke-direct {v3, p1, v1, v2}, Lcom/inmobi/media/r30;-><init>(Lcom/inmobi/media/o30;Lcom/inmobi/media/a50;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
