.class final Lcom/bytedance/sdk/openadsdk/utils/dta$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/ViewGroup;ZIZLcom/bytedance/sdk/openadsdk/utils/dta$ahm;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Z

.field final synthetic kgy:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup;Z)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->kgy:Landroid/view/ViewGroup;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->ahm:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWindowFocusChanged(Z)V
    .locals 5

    const v0, 0x1f000045

    .line 124
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->kgy:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/utils/dta$ahm;

    if-eqz v1, :cond_0

    .line 126
    invoke-interface {v1, p1}, Lcom/bytedance/sdk/openadsdk/utils/dta$ahm;->kgy(Z)V

    .line 127
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->kgy:Landroid/view/ViewGroup;

    const v2, 0x1f000046

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->ahm:Z

    invoke-static {p1, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/utils/dta$ahm;Ljava/lang/Integer;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 142
    const-string v1, "VOAanA24ZtCmRdRInzKoKVXpKJE="

    const/16 v2, 0x8e

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE5kFqSRI"

    const-string v4, "becogjaoYMuTDoQ="

    invoke-static {p1, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onWindowFocusChanged exception "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/utils/dta$3;->kgy:Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ViewUtils"

    invoke-static {v0, v1, p1}, Lcom/bytedance/sdk/openadsdk/ApmHelper;->reportCustomError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
