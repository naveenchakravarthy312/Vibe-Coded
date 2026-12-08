.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$4;
.super Lcom/bytedance/sdk/openadsdk/activity/single/uq$noq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->um()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;J)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$noq;-><init>(J)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 312
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra$4;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ra;->at:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x258

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessage(I)Z

    return-void
.end method
