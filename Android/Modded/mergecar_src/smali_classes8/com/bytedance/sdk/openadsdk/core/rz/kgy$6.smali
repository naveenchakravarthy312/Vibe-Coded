.class Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/ahm/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)V
    .locals 0

    .line 394
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/view/View;I)V
    .locals 0

    .line 397
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 398
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy$6;->kgy:Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/rz/kgy;)Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/api/banner/PAGBannerAdWrapperListener;->onAdClicked()V

    :cond_0
    return-void
.end method
