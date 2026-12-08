.class public final synthetic Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/cp;

.field public final synthetic f$1:Lcom/inmobi/media/yz;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/yz;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/cp;

    iput-object p2, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;->f$1:Lcom/inmobi/media/yz;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;->f$1:Lcom/inmobi/media/yz;

    check-cast p1, Lcom/inmobi/media/b70;

    invoke-static {v0, v1, p1}, Lcom/inmobi/media/cp;->a(Lcom/inmobi/media/cp;Lcom/inmobi/media/yz;Lcom/inmobi/media/b70;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
