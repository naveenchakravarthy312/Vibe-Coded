.class public final synthetic Lcom/inmobi/media/v30;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/w30;)V
    .locals 7

    .line 1
    const-class v3, Lcom/inmobi/media/w30;

    const-string v5, "instantiateBillingClientV7(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient;"

    const/4 v6, 0x0

    const/4 v1, 0x1

    const-string v4, "instantiateBillingClientV7"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, Landroid/content/Context;

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    iget-object v0, p0, Lkotlin/jvm/internal/FunctionReferenceImpl;->receiver:Ljava/lang/Object;

    check-cast v0, Lcom/inmobi/media/w30;

    .line 70
    invoke-virtual {v0, p1}, Lcom/inmobi/media/w30;->b(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient;

    move-result-object p1

    return-object p1
.end method
