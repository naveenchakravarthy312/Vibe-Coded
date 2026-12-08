.class Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/gf/rz;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Ljava/lang/String;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm/ct;->kgy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
