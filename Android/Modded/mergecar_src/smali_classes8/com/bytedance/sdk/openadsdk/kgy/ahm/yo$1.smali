.class Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;->onAdClicked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;)Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 27
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo$1;->kgy:Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/ahm/yo;)Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAdInteractionListener;->onAdClicked()V

    :cond_0
    return-void
.end method
