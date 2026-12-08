.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/jpc$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/content/Context;Landroid/content/Intent;ZI)V
    .locals 1

    if-eqz p3, :cond_0

    .line 464
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy;->uq:Lcom/bytedance/sdk/component/gf/ahm/rz;

    if-nez p1, :cond_0

    .line 465
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$ahm;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    const-string p4, "net connect task"

    iget-object v0, p3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy;->rz:Ljava/util/List;

    invoke-direct {p2, p3, p4, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$ahm;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy;Ljava/lang/String;Ljava/util/List;)V

    iput-object p2, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy;->uq:Lcom/bytedance/sdk/component/gf/ahm/rz;

    .line 466
    invoke-static {}, Lcom/bytedance/sdk/component/utils/gf;->kgy()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy;->uq:Lcom/bytedance/sdk/component/gf/ahm/rz;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
