.class Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->ahm:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->safedk_ahm$kgy$1_onClick_a9c0680acfc5261194b83181287d81f1(Landroid/view/View;)V

    return-void
.end method

.method public safedk_ahm$kgy$1_onClick_a9c0680acfc5261194b83181287d81f1(Landroid/view/View;)V
    .locals 1
    .param p1, "p0"    # Landroid/view/View;

    .line 331
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->ahm:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;->getAdapterPosition()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 333
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->ahm:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;->ct:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 334
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy$1;->ahm:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm$kgy;->ct:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;

    check-cast p1, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm;Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;)V

    :cond_0
    return-void
.end method
