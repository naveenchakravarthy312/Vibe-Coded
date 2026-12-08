.class public final synthetic Lcom/inmobi/media/l30$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/l30$$ExternalSyntheticLambda6;->f$0:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/l30$$ExternalSyntheticLambda6;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    const-string v0, "com.inmobi"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/inmobi/media/l30$$ExternalSyntheticLambda6;->safedk_l30$$ExternalSyntheticLambda6_onClick_dfba75ea8fe9bd2c2968f30f62516de4(Landroid/view/View;)V

    return-void
.end method

.method public safedk_l30$$ExternalSyntheticLambda6_onClick_dfba75ea8fe9bd2c2968f30f62516de4(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/l30$$ExternalSyntheticLambda6;->f$0:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, p1}, Lcom/inmobi/media/l30;->g(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    return-void
.end method
