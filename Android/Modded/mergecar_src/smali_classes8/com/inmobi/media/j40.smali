.class public final Lcom/inmobi/media/j40;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic a:Lcom/inmobi/media/j40;

.field public static final b:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/inmobi/media/j40;

    invoke-direct {v0}, Lcom/inmobi/media/j40;-><init>()V

    sput-object v0, Lcom/inmobi/media/j40;->a:Lcom/inmobi/media/j40;

    const/16 v0, 0xa

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "purchase.purchaseTime"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "purchase.quantity"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "product.productType"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "product.name"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "product.title"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "product.oneTime.formattedPrice"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "product.oneTime.priceCurrencyCode"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "product.subscription.formattedPrice"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "product.subscription.billingPeriod"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "product.subscription.billingCycleCount"

    aput-object v2, v0, v1

    .line 2
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/j40;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
