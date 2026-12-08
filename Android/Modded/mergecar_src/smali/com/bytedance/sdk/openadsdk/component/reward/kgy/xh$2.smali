.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ahm(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 242
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->vrj()V

    .line 243
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->ct(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object v0

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->lqi:Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)I

    move-result v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/gf;->kgy(ILjava/lang/String;)V

    return-void
.end method
