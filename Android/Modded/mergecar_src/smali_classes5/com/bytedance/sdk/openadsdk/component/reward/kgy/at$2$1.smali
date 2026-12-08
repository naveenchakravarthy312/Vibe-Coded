.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;->onSystemUiVisibilityChange(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/at;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/app/Activity;)V

    return-void
.end method
