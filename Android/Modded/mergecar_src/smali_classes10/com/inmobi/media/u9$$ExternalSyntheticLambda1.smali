.class public final synthetic Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/u9;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/u9;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/u9;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    const-string v0, "com.inmobi"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;->safedk_u9$$ExternalSyntheticLambda1_onClick_ddbf13f15d9ad1de212519b6b6cd0054(Landroid/view/View;)V

    return-void
.end method

.method public safedk_u9$$ExternalSyntheticLambda1_onClick_ddbf13f15d9ad1de212519b6b6cd0054(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/u9$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/u9;

    invoke-static {v0, p1}, Lcom/inmobi/media/u9;->a(Lcom/inmobi/media/u9;Landroid/view/View;)V

    return-void
.end method
