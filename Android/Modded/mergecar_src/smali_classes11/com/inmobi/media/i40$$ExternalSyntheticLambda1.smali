.class public final synthetic Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$2:Lcom/inmobi/media/i40;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$4:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/i40;Lkotlin/jvm/functions/Function1;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p3, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$2:Lcom/inmobi/media/i40;

    iput-object p4, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$4:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v1, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$2:Lcom/inmobi/media/i40;

    iget-object v3, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$3:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lcom/inmobi/media/i40$$ExternalSyntheticLambda1;->f$4:Ljava/util/Map;

    move-object v5, p1

    check-cast v5, Lcom/android/billingclient/api/BillingResult;

    move-object v6, p2

    check-cast v6, Ljava/util/List;

    invoke-static/range {v0 .. v6}, Lcom/inmobi/media/i40;->a(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/concurrent/atomic/AtomicInteger;Lcom/inmobi/media/i40;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
