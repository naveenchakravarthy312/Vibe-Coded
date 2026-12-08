.class Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/model/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/uq;Lcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 0

    .line 708
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 711
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->kgy:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 714
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->um(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 716
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->noq(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Ljava/lang/String;)V

    .line 717
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->noq(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/kgy;->ct()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Ljava/util/List;)V

    .line 719
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$3;->ahm:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->fpp(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)V

    return-void
.end method
