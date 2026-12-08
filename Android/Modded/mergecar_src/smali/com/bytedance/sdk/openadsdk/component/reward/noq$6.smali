.class Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/jpc$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/noq;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/content/Context;Landroid/content/Intent;ZI)V
    .locals 0

    if-nez p3, :cond_0

    return-void

    .line 426
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/noq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/noq;)Lcom/bytedance/sdk/component/gf/ahm/rz;

    move-result-object p1

    if-nez p1, :cond_1

    .line 427
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/rz;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/component/reward/noq;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/noq;)Ljava/util/List;

    move-result-object p3

    const-string p4, "fsv net connect task"

    invoke-direct {p2, p4, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/rz;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/noq;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/noq;Lcom/bytedance/sdk/component/gf/ahm/rz;)Lcom/bytedance/sdk/component/gf/ahm/rz;

    .line 429
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/component/utils/gf;->kgy()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/noq$6;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/noq;

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/noq;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/noq;)Lcom/bytedance/sdk/component/gf/ahm/rz;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
