.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;->ahm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public m_()V
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

    if-eqz v0, :cond_0

    .line 38
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;->kgy()V

    :cond_0
    return-void
.end method

.method public n_()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/vs$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;

    if-eqz v0, :cond_0

    .line 45
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/kgy;->ahm()V

    :cond_0
    return-void
.end method

.method public o_()V
    .locals 0

    return-void
.end method
