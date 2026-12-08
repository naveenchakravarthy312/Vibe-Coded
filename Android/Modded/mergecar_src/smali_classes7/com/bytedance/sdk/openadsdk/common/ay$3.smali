.class Lcom/bytedance/sdk/openadsdk/common/ay$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/common/xh$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/common/ay;->twf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/common/ay;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/common/ay;)V
    .locals 0

    .line 571
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$3;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Landroid/view/View;)V
    .locals 1

    .line 579
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$3;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/common/ay;->rz:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 1

    .line 574
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$3;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/common/ay;->rz:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/FilterWord;)V
    .locals 1

    .line 588
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/ay$3;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/common/ay;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/FilterWord;->hasSecondOptions()Z

    move-result p1

    if-nez p1, :cond_0

    .line 589
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/ay$3;->kgy:Lcom/bytedance/sdk/openadsdk/common/ay;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/common/ay;->uq:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_0
    return-void
.end method
